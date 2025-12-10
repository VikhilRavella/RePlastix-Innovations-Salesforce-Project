@isTest
public class InventoryManagerTest {

    @testSetup
    static void setup() {

        // Create Product
        Re_Plastic_Innovations_Recycled_Product__c prod =
            new Re_Plastic_Innovations_Recycled_Product__c(
                Name = 'Test Product',
                Stock_Level__c = 50,
                Threshold__c = 10,
                Price__c = 100
            );
        insert prod;

        // Create Orders
        List<Re_Plastic_Innovations_Order__c> orders =
            new List<Re_Plastic_Innovations_Order__c>{
                new Re_Plastic_Innovations_Order__c(
                    Recycled_Product__c = prod.Id,
                    Quantity__c = 20
                ),
                new Re_Plastic_Innovations_Order__c(
                    Recycled_Product__c = prod.Id,
                    Quantity__c = 40
                )
            };
        insert orders;
    }

    @isTest
    static void testProcessOrderStock() {

        Re_Plastic_Innovations_Recycled_Product__c p =
            [SELECT Stock_Level__c FROM
             Re_Plastic_Innovations_Recycled_Product__c LIMIT 1];

        System.assertEquals(0, p.Stock_Level__c);

        List<Re_Plastic_Innovations_Restock_Request__c> rr =
            [SELECT Requested_Quantity__c FROM
            Re_Plastic_Innovations_Restock_Request__c];

        System.assertEquals(1, rr.size());
        System.assertEquals(10, rr[0].Requested_Quantity__c);
    }

    @isTest
    static void testProcessRestockApproval() {

        List<Re_Plastic_Innovations_Restock_Request__c> pending =
            [SELECT Id, Product__c, Requested_Quantity__c
             FROM Re_Plastic_Innovations_Restock_Request__c];

        for (Re_Plastic_Innovations_Restock_Request__c req : pending) {
            req.Status__c = 'Approved';
        }

        Test.startTest();
        update pending;
        Test.stopTest();

        Re_Plastic_Innovations_Recycled_Product__c after =
            [SELECT Stock_Level__c FROM
             Re_Plastic_Innovations_Recycled_Product__c LIMIT 1];

        System.assertEquals(10, after.Stock_Level__c);
    }
}
