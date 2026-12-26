-- PerfectFit Catalog Seed Data (FK-ordered for SQL Server)
-- Run after applying EF Core migrations (dotnet ef database update).
-- Excludes all user/account/activity/session tables.
SET NOCOUNT ON;
GO

-- ============================================================
-- Foods
-- ============================================================
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bcd29789-2f53-4c87-add4-042b30c42c3d', N'Hummus (1 tbsp)', 2.1, 1.2, 1.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'9d557b04-1941-4e5d-8fd9-0a9d814eb387', N'Food #1', 1, 1, 1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'58aca878-3708-4597-9c91-0cc28d883626', N'Salsa (1 tbsp)', 7, 1.5, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', N'Sweet corn (1/2 cup /cooked)', 14.65, 2.48, 0.91)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7359b207-2979-4997-9347-13b86b1ffdf3', N'Chicken ( 5 ounce / cooked)', 0, 38, 20)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'95d061ce-3c3c-4627-93c6-17a5516c6f21', N'Green Apple (1 pc)', 25, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a93c18f9-de7c-4243-b250-1a10f6422e69', N'Pesto (1 tbsp)', 1.2, 1.8, 8.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'dd50a682-8a3f-40af-824e-1a4077e77fe8', N'Butter (1 tsp)', 0, 0, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b0f2783f-787e-4ca7-b382-1ab0bf4f1661', N'Unsweetened coconut (15 grams)', 4, 1, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'267bbbbc-c721-4c41-bec2-1d95e64144a4', N'Full-fat plain yogurt (100 grams)', 4.7, 3.5, 3.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', N'Kidney Beans (1/2 cup)', 55, 21.5, 0.75)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', N'Egg (Fried, Boiled)', 1.1, 13, 11)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', N'Sliced Strawberries (1 cup)', 11, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f9a4fba7-7a24-4eee-a4a5-29fd417d0893', N'Chopped White Onion (1 cup or 3-5 ounce)', 9.3, 1.1, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', N'Chipotle Burrito (1 bowl)', 7, 32, 42)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'77a92037-b47b-4ac1-aa8a-2bc5b7b97df6', N'Slice of bread', 6, 1.1, 0.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'13e20f59-2576-46b0-ab47-2c4635cada1a', N'Natural Peanut Butter (1 tbsp)', 6, 8.23, 7.95)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', N'Baked Cod', 0.1, 4.8, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'344eb7bb-ca54-41ec-b768-2feb87593494', N'Ezekiel Bread', 15, 4, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'479eb7e9-3063-4e44-a96a-31420204d798', N'Kale (1 cup)', 6, 2.9, 0.6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', N'Eggplant (1 cup / cooked)', 8.39, 0.8, 3.89)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7f23017d-8d14-453f-9c52-391f47cda810', N'Whole-grain wrap', 30, 6, 4.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', N'Arugula (1 cup)', 0.36, 0.26, 0.07)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', N'Wild-caught Salmon', 0, 22, 5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'819b956c-68a1-4414-95df-407f58a1af1b', N'Apple (Medium size)', 25, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'9598f551-0d39-4274-899d-41ddccdaaad0', N'Cucumber (Medium size)', 6, 3, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'efa28b25-29de-46cc-a7e6-448e195e2c1e', N'Baked Chicken (5-7 ounce)', 0, 54, 3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'ca56c07e-b903-4c0c-8e42-464ab473978f', N'Corn Tortilla', 45, 6, 2.9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2dab8cba-b93d-4452-83b2-4db81a4e0950', N'Parmesan Cheese (1 tbsp)', 0.2, 1.9, 1.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'284092c4-4b93-4e99-bb46-501c5eb12d83', N'Avocado', 9, 2, 15)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'eaa79892-3d04-4d76-ae33-5110cdf36040', N'Grilled Shrimp (1 ounce)', 2, 15, 11)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b9140f29-b404-492d-a637-52e2d047021d', N'Whole-wheat Pita (1 pc, 1 whole)', 24.4, 5.5, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', N'Shredded Carrots', 7, 0.3, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'849e9965-6092-4080-9b1f-5dbd33074d66', N'Red Peppers (1 cup)', 6.04, 0.85, 0.18)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', N'Blackberries (1 cup)', 14, 2, 0.7)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'9468fd1e-e90f-4c77-92d8-62a731273fec', N'Sliced Almonds (1/4 cup)', 6, 6, 16)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', N'White Beans (1 cup / cooked)', 44, 17, 0.6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bbac70a2-5547-42fb-89ad-67925afd5fc7', N'Baked Salmon (3-5 Ounce)', 0, 23, 10.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', N'Whole-Wheat Pasta (1 cup)', 37, 7.5, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'85e3129c-99f9-42cf-b2ba-6b4ae101db89', N'JalapeÃ±o pepper (1 pc)', 0.9, 0.1, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2f6d2b0e-064b-413d-ba64-71b893f90d7b', N'Vegetable Roll (1 pc)', 12, 2, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4a03dc72-63cd-46f1-bad2-73075715502d', N'Spinach (1 cup / cooked)', 7, 5.35, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd320afa7-8a77-43c4-9303-758e68b1523a', N'Celery (1 cup)', 3, 0.1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'50ec899b-8861-47fa-ad9c-77803910c974', N'Salmon Sashimi (1 slice)', 0, 6, 2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'648c6547-9e4a-46f9-ae7a-79fd69368287', N'Egg (not)', 0.3, 4.7, 5.6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', N'Asparagus (1 cup / cooked, boiled, drained)', 3.7, 2.16, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', N'Blueberries (1 cup)', 21, 1.1, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'50ae09bc-f7b3-4919-b32a-8769744aad95', N'Grapes (1 cup)', 16, 0.6, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', N'Chopped Onion', 1.01, 0.09, 0.01)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c275a95a-cae4-43e7-8a28-8c93c074a880', N'Muenster Cheese (1 ounce)', 0.3, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd3d77240-759c-4de7-8784-8ce90e38447c', N'Avocado (1/2)', 4.5, 1, 7.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', N'Sweet Potato (1 cup / frozen, cooked, bakked, without salt)', 41, 3.01, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', N'Tomato (1 slice)', 0.8, 0.2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', N'Cherry Tomatoes (1 cup)', 5.84, 1.31, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'aba5a58b-6100-490b-970b-9aaf575e8616', N'Oatmeal cooked (1 cup)', 27, 5, 2.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'8b11b01f-9272-4dbd-a469-9f8371600b30', N'Mushrooms (1 cup)', 2.3, 2.2, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'89ee3120-c4d2-4805-9798-a10543be5d4c', N'Lentils (1/2 cup)', 23, 9, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'369ac882-826a-4e42-8201-a166522597ac', N'Ground Turkey (1 ounce)', 0, 8, 3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e6391c3a-daeb-42f8-9f32-a3f93a81a0e2', N'Cashew Butter (1 tbsp)', 4.4, 2.8, 8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a419ef64-81f5-4a8f-9686-a645def973c8', N'Black Beans (1/2 cup)', 22, 8, 0.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'27e5b17c-5dd9-48c6-9901-a74408cc2dbd', N'Shredded Cheese (1 ounce)', 0.4, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'805d944e-33fa-4bdc-9368-ae809866da1b', N'Leaf vegetable (1 cup)', 1.1, 0.9, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2cfab4db-79fb-420c-85ef-ae837664fcca', N'Whole-wheat Tortilla (1 pc)', 23, 3.5, 1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'1005397d-1e4d-486d-b9dd-b093289567d1', N'Cinnamon (1 tsp)', 2.1, 0.1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f925b947-7012-469a-a667-b0d1bd042333', N'Crushed Tomatoes (1 cup)', 10, 3, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', N'A cup of broccoli (cooked, roasted, steamed)', 6, 3, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', N'Green Salad', 1.8, 0.8, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', N'Mozzarella (1 ounce; 28 grams)', 1, 6, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b886aa83-498f-463d-8a36-c06a8545243f', N'Wild Rice (1 cup / cooked)', 120, 24, 1.7)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', N'Almond Butter (1 tbsp)', 3, 3.4, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'3cabc7f7-67ef-4665-978f-c2d3cf9da34c', N'Wheat Bread (1 slice)', 12, 3.6, 0.9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'3fe6818e-b17f-4704-843d-c2f89cc50681', N'Canned Tuna (5 ounce)', 0, 20, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', N'Raspberries (1 cup)', 15, 1.5, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'89824cea-06f6-4f28-b45e-c39e75e90054', N'Roasted Butternut squash (1 cup)', 22, 2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', N'Hemp seeds (1 tbsp)', 1.73, 1.83, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7895a140-2778-43a3-b0b3-cd711d207bca', N'Chia seeds (100 grams)', 42, 17, 31)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', N'Roasted Brussels sprouts', 11.08, 3.4, 0.78)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'43125318-b932-48e2-ad1a-d2f0b18b2922', N'Brown Rice (1 cup / cooked)', 45, 5, 1.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e7a5d153-0224-49d3-b9cd-d39d5b975264', N'A cup of cooked quinoa', 39, 8, 2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', N'Goat Cheese (1 ounce)', 0.1, 6, 8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', N'Cheddar Cheese (1 ounce)', 0.4, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'29cc9bd5-ccee-4a77-84f7-e2500876a586', N'Feta cheese (1 ounce)', 1.2, 4, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'fa2399cd-3b9e-4f55-a12f-e454bbb49f63', N'Protein powder (1 scoop)', 6, 30, 1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', N'Chopped Garlic', 1, 0.2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a9f7d5fb-2966-4745-b656-eca12d2129c3', N'Plain Greek Yogurt (7 ounce)', 7, 18, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', N'Mayonnaise (1 tbsp)', 0.1, 0.1, 10)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', N'Chickpeas', 61, 19, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'32022197-60ed-48ae-a398-f56487fc7b3c', N'Banana (1/2 sliced)', 13.5, 0.65, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'278e0a25-f280-4df4-a980-f97c5e90e64f', N'Grilled Chicken (4-7 ounce)', 0.1, 23, 15)
GO

-- ============================================================
-- MealPlans
-- ============================================================
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'7590697f-7e5a-4d8e-817d-03f444128294', N'The Fresh Diet', N'Each food group''s recommended amount is included in this meal plan. Depending on the foods you eat from each of the food groups.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'f9949cea-bad1-4629-a720-07801701c3d9', N'Sakar Life', N'We specialize in fresh, organic, perfectly portioned meals to your home or office, so you can get back to feeling great.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016', N'Clean Eats', N'Clean eating is a diet concept that involves avoiding refined and processed foods, as well as foods that contain artificial ingredients such as preservatives and additives. The goal is to eat whole, natural foods instead.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321', N'Ultra Foods', N'A weekly meal plan is the most effective way to cook healthier meals for your family while also saving money and time.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'53011172-fa02-461e-95c2-54512f084c90', N'Hello Fresh', N'This meal plan will gives you a quality meal for your daily diet especially to those who are athlete. With the nutritional information and fresh, pre-measured ingredients will help you complete your meal for the whole day.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4', N'Skinny Eats', N'With this meal plan, fresh produce is the order of the day. Followers of some modified versions of the diet are instructed to eat also vegetables and fruit. Foods should have the fewest calories possible.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'1f1e7e51-f647-4d56-9a46-aae1c992ec24', N'Your Fresh Foods', N'The season''s most delicious foods come together for a week of healthy meals, snacks and meal-prep ideas, geared to help you jump-start a healthy weight.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16', N'Nutrifit', N'The best weapons against heart disease are a healthy diet and lifestyle. Incorporating heart-healthy foods, exercising more, maintaining a healthy weight, and quitting smoking can all help to cut cardiovascular disease-related deaths by half.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'eedc0825-b8f4-45d1-8102-e24c03366980', N'Your Fit Meals', N'This springtime clean-eating meal plan highlights the best of the season while avoiding added sugar and processed foods.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'73039b3a-d923-45e7-8f28-ee4166ab9f4c', N'Fit Caters', N'Eating healthy and coming up with new weekly meal ideas should not be a challenge when it comes to improving your health. This meal plan will gives you a quality meal for your daily diet especially to those who are athlete.', NULL)
GO

-- ============================================================
-- Meals
-- ============================================================
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'85e1d6f2-f4a4-4b72-a907-0acd9fc4834e', 0, 2, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'979408b3-2c58-4500-b0a5-2cdfcdd218bd', 0, 4, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7080b602-9eb2-439e-a58a-ab1d57c9c2aa', 0, 6, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a26e6dac-f126-47b5-85b3-8f5427be71c4', 3, 2, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb', 3, 4, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'df550516-a83a-461a-b591-5c3912500d73', 3, 6, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0d58e3e9-7723-4f8e-828e-25ebae0434e8', 0, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'12bd5c12-eae6-4bf6-a7df-956d050b8ad6', 0, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'119773ba-39a6-4810-b081-5707189ea3f0', 0, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fb817c4e-f0ab-48e0-bd90-95041ae41dd9', 1, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bd30f3a4-8472-4daf-a585-a082f122a042', 1, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7d3dfa6a-48d6-4052-b12b-4bc2acbdae26', 1, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd1a80cd3-5e51-4713-80b8-564ce0a8550a', 3, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'346d1298-4789-4841-b0de-f17b174b8c72', 3, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e', 3, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ca03b0a7-e1f1-4707-b816-14b66d53ed40', 0, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9d878edb-4841-4a6c-a9a9-b62a4b343c6e', 0, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1c32e224-1065-4f28-9ed6-d882e4e7ebcb', 1, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'29392234-7818-4252-a4c7-957a2a95e7ff', 1, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b8671753-820a-4f4e-a525-2d0bf0468660', 3, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'65f515fa-bea9-47ea-959b-0e7cb5f13b98', 3, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'25a4833a-624a-4693-aad7-e6cb2117c2e0', 1, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd', 1, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6d5c5e9d-b654-49fb-a9cd-3cbf713757aa', 3, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7924ac69-0726-4eb3-9948-e267d7ddc04a', 3, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce', 1, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4', 1, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd66eaef2-0091-402d-a65a-d8173f509d89', 2, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5d556972-f35e-47b2-bf56-c665b1c8c3ab', 2, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7de36aa5-2d50-4874-a103-34ffb73697b6', 3, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f345e42c-7022-4933-8a08-3081a49208b0', 3, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a57c2ee6-535b-40ac-9538-3edfa9e419a0', 0, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1aaf4bcc-6e4a-4d7a-a322-54b51cb84a52', 0, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'13bbeb78-1713-4be4-a620-bd83a26ad86d', 0, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd82455e5-a6b0-4973-a0dc-9336be237eb9', 1, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7', 1, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09', 1, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'00da0c23-7b4b-4810-8ba1-7e94ad15f606', 3, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c7688db7-2cb0-43d3-8e62-f78d67bc444c', 3, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'56ca3aee-3526-4c0d-8ebe-cd38a6d8d43d', 3, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'14e1c03e-7d86-4867-bd95-01acaec8d38b', 0, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c71d9864-bd0b-4fb0-82de-292bc8a07fae', 0, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8fe3d962-4ec5-407b-9776-6300a16ae3df', 0, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c', 1, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'38d8ae08-d610-4a90-8270-81cd0872ed82', 1, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea', 1, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4afd10ed-e2e5-4b7f-9595-976681d666d3', 3, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'81ec7607-f927-4205-9dc7-9f087ed6210f', 3, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c9152be5-56e1-47ce-a05f-a2c318075a03', 3, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2dcb60e4-2b21-473b-84da-aeccdc974a84', 1, 0, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5', 1, 2, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'08e99332-ae8d-4220-b0ac-3723c668f18e', 1, 4, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e2775937-758f-4375-9744-48c9b7495d51', 3, 0, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e0829b9f-1820-4a07-8256-ff62422f92ed', 3, 2, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bff1b6c6-8e5b-446c-bf81-9ceb3a6d5297', 3, 4, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3be42a34-e070-48cb-b5da-ac97cd5eae75', 0, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bd71b268-20cd-45a4-84cd-af07d0f88084', 0, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fb0fe00a-d339-41a3-8a84-d7fdc307a9ed', 0, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c04f07d0-c13c-45e9-ac2c-da3f255bc611', 1, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9120866c-9b80-4935-b063-e59eef9a4238', 1, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5', 1, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6', 0, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c5d98561-d277-4b1d-a163-42ae7a73d003', 0, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'412d2d69-bdea-47d7-bac5-cdcacee54415', 0, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b8040eef-54b2-441e-993c-168ad45bdfc0', 1, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5a26c00d-ef23-4b24-920e-abfb80f2340f', 1, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'352d173f-0c55-4be4-8cff-78c750bda8dc', 1, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8239515e-9fc2-4334-aef8-0c46a45dd158', 2, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'da412732-6268-49a4-bb21-aea2c83edbb4', 2, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'086e5bf1-562c-4ecb-8046-4df960b0b115', 2, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO

-- ============================================================
-- Servings
-- ============================================================
SET IDENTITY_INSERT [dbo].[Servings] ON
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'14e1c03e-7d86-4867-bd95-01acaec8d38b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (3, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'c71d9864-bd0b-4fb0-82de-292bc8a07fae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (4, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'8fe3d962-4ec5-407b-9776-6300a16ae3df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (5, N'77a92037-b47b-4ac1-aa8a-2bc5b7b97df6', 1, N'14e1c03e-7d86-4867-bd95-01acaec8d38b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (6, N'77a92037-b47b-4ac1-aa8a-2bc5b7b97df6', 1, N'c71d9864-bd0b-4fb0-82de-292bc8a07fae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1003, N'77a92037-b47b-4ac1-aa8a-2bc5b7b97df6', 1, N'8fe3d962-4ec5-407b-9776-6300a16ae3df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1004, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'14e1c03e-7d86-4867-bd95-01acaec8d38b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1008, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'c71d9864-bd0b-4fb0-82de-292bc8a07fae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1011, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'8fe3d962-4ec5-407b-9776-6300a16ae3df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1012, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1013, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'38d8ae08-d610-4a90-8270-81cd0872ed82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1014, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1016, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1018, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'38d8ae08-d610-4a90-8270-81cd0872ed82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1019, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1020, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1021, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'38d8ae08-d610-4a90-8270-81cd0872ed82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1022, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1023, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1024, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'38d8ae08-d610-4a90-8270-81cd0872ed82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1025, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1026, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'cb1b088a-969d-4975-b6d0-7a1e4d39f18c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1027, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'38d8ae08-d610-4a90-8270-81cd0872ed82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1028, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'a9c2bbc3-88aa-4664-87a8-8cfb0cf3f5ea')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1029, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 4, N'4afd10ed-e2e5-4b7f-9595-976681d666d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1030, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 4, N'81ec7607-f927-4205-9dc7-9f087ed6210f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1031, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 4, N'c9152be5-56e1-47ce-a05f-a2c318075a03')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1032, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'4afd10ed-e2e5-4b7f-9595-976681d666d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1033, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'81ec7607-f927-4205-9dc7-9f087ed6210f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1034, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'c9152be5-56e1-47ce-a05f-a2c318075a03')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1035, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'4afd10ed-e2e5-4b7f-9595-976681d666d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1036, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'81ec7607-f927-4205-9dc7-9f087ed6210f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1037, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'c9152be5-56e1-47ce-a05f-a2c318075a03')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1038, N'267bbbbc-c721-4c41-bec2-1d95e64144a4', 1, N'3be42a34-e070-48cb-b5da-ac97cd5eae75')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1039, N'267bbbbc-c721-4c41-bec2-1d95e64144a4', 1, N'bd71b268-20cd-45a4-84cd-af07d0f88084')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1040, N'267bbbbc-c721-4c41-bec2-1d95e64144a4', 1, N'fb0fe00a-d339-41a3-8a84-d7fdc307a9ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1041, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'3be42a34-e070-48cb-b5da-ac97cd5eae75')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1042, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'bd71b268-20cd-45a4-84cd-af07d0f88084')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1043, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'fb0fe00a-d339-41a3-8a84-d7fdc307a9ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1044, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 4, N'3be42a34-e070-48cb-b5da-ac97cd5eae75')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1045, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 4, N'bd71b268-20cd-45a4-84cd-af07d0f88084')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1046, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 4, N'fb0fe00a-d339-41a3-8a84-d7fdc307a9ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1047, N'7895a140-2778-43a3-b0b3-cd711d207bca', 2, N'3be42a34-e070-48cb-b5da-ac97cd5eae75')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1048, N'7895a140-2778-43a3-b0b3-cd711d207bca', 2, N'bd71b268-20cd-45a4-84cd-af07d0f88084')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1049, N'7895a140-2778-43a3-b0b3-cd711d207bca', 2, N'fb0fe00a-d339-41a3-8a84-d7fdc307a9ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1050, N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', 2, N'c04f07d0-c13c-45e9-ac2c-da3f255bc611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1051, N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', 2, N'9120866c-9b80-4935-b063-e59eef9a4238')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1052, N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', 2, N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1053, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'c04f07d0-c13c-45e9-ac2c-da3f255bc611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1054, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'9120866c-9b80-4935-b063-e59eef9a4238')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1055, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1056, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'c04f07d0-c13c-45e9-ac2c-da3f255bc611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1058, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'9120866c-9b80-4935-b063-e59eef9a4238')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1059, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1060, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'c04f07d0-c13c-45e9-ac2c-da3f255bc611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1061, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'9120866c-9b80-4935-b063-e59eef9a4238')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1062, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1063, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'c04f07d0-c13c-45e9-ac2c-da3f255bc611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1064, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'9120866c-9b80-4935-b063-e59eef9a4238')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1065, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'407ce5d7-37d8-4fce-b2dd-a73bf65668f5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1066, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1067, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1068, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1069, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1070, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1072, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1073, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1074, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1075, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1076, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1077, N'c275a95a-cae4-43e7-8a28-8c93c074a880', 1, N'25a4833a-624a-4693-aad7-e6cb2117c2e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1078, N'c275a95a-cae4-43e7-8a28-8c93c074a880', 1, N'c13deafd-ca3d-4d03-ac6b-c204bd04b5fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1080, N'369ac882-826a-4e42-8201-a166522597ac', 3, N'6d5c5e9d-b654-49fb-a9cd-3cbf713757aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1081, N'369ac882-826a-4e42-8201-a166522597ac', 3, N'7924ac69-0726-4eb3-9948-e267d7ddc04a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1082, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'6d5c5e9d-b654-49fb-a9cd-3cbf713757aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1083, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'7924ac69-0726-4eb3-9948-e267d7ddc04a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1084, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'6d5c5e9d-b654-49fb-a9cd-3cbf713757aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1085, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'7924ac69-0726-4eb3-9948-e267d7ddc04a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1086, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'6d5c5e9d-b654-49fb-a9cd-3cbf713757aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1087, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'7924ac69-0726-4eb3-9948-e267d7ddc04a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1088, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'85e1d6f2-f4a4-4b72-a907-0acd9fc4834e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1089, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'979408b3-2c58-4500-b0a5-2cdfcdd218bd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1090, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'7080b602-9eb2-439e-a58a-ab1d57c9c2aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1091, N'344eb7bb-ca54-41ec-b768-2feb87593494', 1, N'85e1d6f2-f4a4-4b72-a907-0acd9fc4834e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1092, N'344eb7bb-ca54-41ec-b768-2feb87593494', 1, N'979408b3-2c58-4500-b0a5-2cdfcdd218bd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1093, N'344eb7bb-ca54-41ec-b768-2feb87593494', 1, N'7080b602-9eb2-439e-a58a-ab1d57c9c2aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1094, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'85e1d6f2-f4a4-4b72-a907-0acd9fc4834e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1095, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'979408b3-2c58-4500-b0a5-2cdfcdd218bd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1096, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'7080b602-9eb2-439e-a58a-ab1d57c9c2aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1097, N'32022197-60ed-48ae-a398-f56487fc7b3c', 1, N'85e1d6f2-f4a4-4b72-a907-0acd9fc4834e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1098, N'32022197-60ed-48ae-a398-f56487fc7b3c', 1, N'979408b3-2c58-4500-b0a5-2cdfcdd218bd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1099, N'32022197-60ed-48ae-a398-f56487fc7b3c', 1, N'7080b602-9eb2-439e-a58a-ab1d57c9c2aa')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1100, N'a419ef64-81f5-4a8f-9686-a645def973c8', 2, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1101, N'a419ef64-81f5-4a8f-9686-a645def973c8', 2, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1102, N'a419ef64-81f5-4a8f-9686-a645def973c8', 2, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1103, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1104, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1105, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1107, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1108, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1109, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1110, N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', 1, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1111, N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', 1, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1112, N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', 1, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1113, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1114, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1115, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1116, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'a26e6dac-f126-47b5-85b3-8f5427be71c4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1117, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'0019c3b1-30bb-4fab-8201-f17ce9a87ccb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1119, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'df550516-a83a-461a-b591-5c3912500d73')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1120, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1121, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1122, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1123, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1124, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1125, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1126, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 1, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1127, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 1, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1128, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 1, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1129, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1130, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1131, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1132, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1133, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1134, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1135, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'2dcb60e4-2b21-473b-84da-aeccdc974a84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1136, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'82a0efa4-2711-4a81-97a6-b0d67dd68aa5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1137, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'08e99332-ae8d-4220-b0ac-3723c668f18e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1138, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 4, N'e2775937-758f-4375-9744-48c9b7495d51')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1139, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 4, N'e0829b9f-1820-4a07-8256-ff62422f92ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1140, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 4, N'bff1b6c6-8e5b-446c-bf81-9ceb3a6d5297')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1141, N'ca56c07e-b903-4c0c-8e42-464ab473978f', 2, N'e2775937-758f-4375-9744-48c9b7495d51')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1142, N'ca56c07e-b903-4c0c-8e42-464ab473978f', 2, N'e0829b9f-1820-4a07-8256-ff62422f92ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1143, N'ca56c07e-b903-4c0c-8e42-464ab473978f', 2, N'bff1b6c6-8e5b-446c-bf81-9ceb3a6d5297')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1144, N'27e5b17c-5dd9-48c6-9901-a74408cc2dbd', 1, N'e2775937-758f-4375-9744-48c9b7495d51')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1145, N'27e5b17c-5dd9-48c6-9901-a74408cc2dbd', 1, N'e0829b9f-1820-4a07-8256-ff62422f92ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1146, N'27e5b17c-5dd9-48c6-9901-a74408cc2dbd', 1, N'bff1b6c6-8e5b-446c-bf81-9ceb3a6d5297')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1147, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'a57c2ee6-535b-40ac-9538-3edfa9e419a0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1148, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'1aaf4bcc-6e4a-4d7a-a322-54b51cb84a52')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1149, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'13bbeb78-1713-4be4-a620-bd83a26ad86d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1150, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'a57c2ee6-535b-40ac-9538-3edfa9e419a0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1151, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'1aaf4bcc-6e4a-4d7a-a322-54b51cb84a52')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1152, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'13bbeb78-1713-4be4-a620-bd83a26ad86d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1153, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'a57c2ee6-535b-40ac-9538-3edfa9e419a0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1154, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'1aaf4bcc-6e4a-4d7a-a322-54b51cb84a52')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1155, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'13bbeb78-1713-4be4-a620-bd83a26ad86d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1156, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 2, N'a57c2ee6-535b-40ac-9538-3edfa9e419a0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1157, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 2, N'1aaf4bcc-6e4a-4d7a-a322-54b51cb84a52')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1158, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 2, N'13bbeb78-1713-4be4-a620-bd83a26ad86d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1159, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1160, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1161, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1162, N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', 1, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1163, N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', 1, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1164, N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', 1, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1165, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1166, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1167, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1168, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1169, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1170, N'805d944e-33fa-4bdc-9368-ae809866da1b', 2, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1171, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1172, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1173, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1174, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'd82455e5-a6b0-4973-a0dc-9336be237eb9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1175, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'3aee7ffa-f1f7-4a8c-91e7-b7d729c759b7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1176, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'b7ad841a-b195-4a9a-bac3-bbf4169e5f09')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1177, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'00da0c23-7b4b-4810-8ba1-7e94ad15f606')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1178, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'c7688db7-2cb0-43d3-8e62-f78d67bc444c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1179, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'56ca3aee-3526-4c0d-8ebe-cd38a6d8d43d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1180, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'00da0c23-7b4b-4810-8ba1-7e94ad15f606')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1181, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'c7688db7-2cb0-43d3-8e62-f78d67bc444c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1182, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'56ca3aee-3526-4c0d-8ebe-cd38a6d8d43d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1183, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'00da0c23-7b4b-4810-8ba1-7e94ad15f606')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1184, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'c7688db7-2cb0-43d3-8e62-f78d67bc444c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1185, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'56ca3aee-3526-4c0d-8ebe-cd38a6d8d43d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1186, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'0d58e3e9-7723-4f8e-828e-25ebae0434e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1187, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'12bd5c12-eae6-4bf6-a7df-956d050b8ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1188, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'119773ba-39a6-4810-b081-5707189ea3f0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1189, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 1, N'0d58e3e9-7723-4f8e-828e-25ebae0434e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1190, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 1, N'12bd5c12-eae6-4bf6-a7df-956d050b8ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1191, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 1, N'119773ba-39a6-4810-b081-5707189ea3f0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1192, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'0d58e3e9-7723-4f8e-828e-25ebae0434e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1193, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'12bd5c12-eae6-4bf6-a7df-956d050b8ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1194, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'119773ba-39a6-4810-b081-5707189ea3f0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1195, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'0d58e3e9-7723-4f8e-828e-25ebae0434e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1196, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'12bd5c12-eae6-4bf6-a7df-956d050b8ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1197, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'119773ba-39a6-4810-b081-5707189ea3f0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1198, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'fb817c4e-f0ab-48e0-bd90-95041ae41dd9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1199, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'bd30f3a4-8472-4daf-a585-a082f122a042')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1200, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'7d3dfa6a-48d6-4052-b12b-4bc2acbdae26')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1201, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1202, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1203, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1204, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1205, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1206, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1207, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1208, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1209, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1210, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1211, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1212, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1213, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1214, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1215, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1216, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'd1a80cd3-5e51-4713-80b8-564ce0a8550a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1217, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'346d1298-4789-4841-b0de-f17b174b8c72')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1218, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'3a22a0ab-3eba-4d8a-b876-1d7f2bbdc68e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1219, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1220, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'c5d98561-d277-4b1d-a163-42ae7a73d003')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1221, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'412d2d69-bdea-47d7-bac5-cdcacee54415')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1222, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1223, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'c5d98561-d277-4b1d-a163-42ae7a73d003')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1224, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'412d2d69-bdea-47d7-bac5-cdcacee54415')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1225, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1226, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'c5d98561-d277-4b1d-a163-42ae7a73d003')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1227, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'412d2d69-bdea-47d7-bac5-cdcacee54415')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1228, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1229, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'c5d98561-d277-4b1d-a163-42ae7a73d003')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1230, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'412d2d69-bdea-47d7-bac5-cdcacee54415')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1231, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'd1b6f53f-f61d-4a32-9f1b-e897cde161c6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1232, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'c5d98561-d277-4b1d-a163-42ae7a73d003')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1233, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'412d2d69-bdea-47d7-bac5-cdcacee54415')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1234, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1235, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1236, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1237, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1238, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1239, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1240, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1241, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1242, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1243, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1244, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1245, N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1246, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1247, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1248, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1249, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'b8040eef-54b2-441e-993c-168ad45bdfc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1250, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'5a26c00d-ef23-4b24-920e-abfb80f2340f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1251, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'352d173f-0c55-4be4-8cff-78c750bda8dc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1252, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'8239515e-9fc2-4334-aef8-0c46a45dd158')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1253, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'da412732-6268-49a4-bb21-aea2c83edbb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1254, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'086e5bf1-562c-4ecb-8046-4df960b0b115')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1255, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'8239515e-9fc2-4334-aef8-0c46a45dd158')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1256, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'da412732-6268-49a4-bb21-aea2c83edbb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1257, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'086e5bf1-562c-4ecb-8046-4df960b0b115')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1258, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 2, N'8239515e-9fc2-4334-aef8-0c46a45dd158')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1259, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 2, N'da412732-6268-49a4-bb21-aea2c83edbb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1260, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 2, N'086e5bf1-562c-4ecb-8046-4df960b0b115')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1261, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'8239515e-9fc2-4334-aef8-0c46a45dd158')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1262, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'da412732-6268-49a4-bb21-aea2c83edbb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1263, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'086e5bf1-562c-4ecb-8046-4df960b0b115')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1264, N'2cfab4db-79fb-420c-85ef-ae837664fcca', 1, N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1265, N'2cfab4db-79fb-420c-85ef-ae837664fcca', 1, N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1266, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1267, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1268, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1269, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1270, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1271, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1272, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'0acf3a2f-7776-4d37-be31-cfcbf38c3bce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1273, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'89d478d8-fb53-4f45-a0fa-c5b9ed967fe4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1275, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1276, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1277, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1278, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1279, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1280, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1281, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1282, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1283, N'fa2399cd-3b9e-4f55-a12f-e454bbb49f63', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1284, N'fa2399cd-3b9e-4f55-a12f-e454bbb49f63', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1286, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1287, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1288, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'd66eaef2-0091-402d-a65a-d8173f509d89')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1289, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'5d556972-f35e-47b2-bf56-c665b1c8c3ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1290, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'7de36aa5-2d50-4874-a103-34ffb73697b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1291, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'f345e42c-7022-4933-8a08-3081a49208b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1292, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'7de36aa5-2d50-4874-a103-34ffb73697b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1294, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'f345e42c-7022-4933-8a08-3081a49208b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1295, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'7de36aa5-2d50-4874-a103-34ffb73697b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1296, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'f345e42c-7022-4933-8a08-3081a49208b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1297, N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', 1, N'7de36aa5-2d50-4874-a103-34ffb73697b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1298, N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', 1, N'f345e42c-7022-4933-8a08-3081a49208b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1299, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'ca03b0a7-e1f1-4707-b816-14b66d53ed40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1300, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'9d878edb-4841-4a6c-a9a9-b62a4b343c6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1301, N'3cabc7f7-67ef-4665-978f-c2d3cf9da34c', 2, N'ca03b0a7-e1f1-4707-b816-14b66d53ed40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1302, N'3cabc7f7-67ef-4665-978f-c2d3cf9da34c', 2, N'9d878edb-4841-4a6c-a9a9-b62a4b343c6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1303, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'ca03b0a7-e1f1-4707-b816-14b66d53ed40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1304, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'9d878edb-4841-4a6c-a9a9-b62a4b343c6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1305, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'1c32e224-1065-4f28-9ed6-d882e4e7ebcb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1306, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'29392234-7818-4252-a4c7-957a2a95e7ff')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1307, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'1c32e224-1065-4f28-9ed6-d882e4e7ebcb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1308, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'29392234-7818-4252-a4c7-957a2a95e7ff')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1309, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'1c32e224-1065-4f28-9ed6-d882e4e7ebcb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1310, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'29392234-7818-4252-a4c7-957a2a95e7ff')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1311, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1312, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1313, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1314, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1315, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1316, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1317, N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1318, N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1319, N'f9a4fba7-7a24-4eee-a4a5-29fd417d0893', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1320, N'f9a4fba7-7a24-4eee-a4a5-29fd417d0893', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1321, N'85e3129c-99f9-42cf-b2ba-6b4ae101db89', 1, N'b8671753-820a-4f4e-a525-2d0bf0468660')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1322, N'85e3129c-99f9-42cf-b2ba-6b4ae101db89', 1, N'65f515fa-bea9-47ea-959b-0e7cb5f13b98')
GO
SET IDENTITY_INSERT [dbo].[Servings] OFF
GO

-- ============================================================
-- Coaches
-- ============================================================
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'3f615817-8583-418a-8801-21bbdd869750', N'Adrian Lopez', N'M', CAST(N'1996-05-15' AS Date), 167, 70, CAST(N'2021-09-05T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'Juan Patton', N'M', CAST(N'2021-01-01' AS Date), 100, 100, CAST(N'2021-01-01T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'37a57061-9699-4889-b94d-358da710ae4d', N'Francis Gerald Enriquez', N'M', CAST(N'1997-01-02' AS Date), 164, 68, CAST(N'2021-09-05T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'5bcf3bd1-e163-4130-b53e-79ce34bfbd5c', N'Brendan Kyle Sorallo', N'M', CAST(N'1997-03-16' AS Date), 166, 70, CAST(N'2021-09-07T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'823563a3-72d0-4ab8-9047-7ccf94c652aa', N'Rendon', N'M', CAST(N'1989-12-12' AS Date), 172, 80, CAST(N'2021-08-20T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'7cedf3be-6e74-43b2-9caf-84d707cf95f0', N'Dan Melvin Ibarra', N'M', CAST(N'1998-03-24' AS Date), 165, 70, CAST(N'2021-09-06T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'4dedec63-9288-440e-8d4f-909f047eb6f5', N'Fritz Bascara', N'M', CAST(N'2000-04-28' AS Date), 163, 62, CAST(N'2021-09-03T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'9a2425db-e039-4c2a-b3db-eec367252103', N'Mary Klee', N'F', CAST(N'1990-07-28' AS Date), 162, 58, CAST(N'2021-06-30T00:00:00.000' AS DateTime), NULL)
GO

-- ============================================================
-- CoachPreferredMealPlans
-- ============================================================
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'3f615817-8583-418a-8801-21bbdd869750', N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'37a57061-9699-4889-b94d-358da710ae4d', N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'9a2425db-e039-4c2a-b3db-eec367252103', N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'5bcf3bd1-e163-4130-b53e-79ce34bfbd5c', N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'823563a3-72d0-4ab8-9047-7ccf94c652aa', N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'4dedec63-9288-440e-8d4f-909f047eb6f5', N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'7cedf3be-6e74-43b2-9caf-84d707cf95f0', N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO

-- ============================================================
-- Workouts
-- ============================================================
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'53807878-9aef-4678-b37e-07c171af1111', N'Push-Up', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'146c5578-72e6-4760-ad52-09af79cfb690', N'Inchworm', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'bb9a9c34-0c71-4044-a1d0-0b168e7d3634', N'Hip Opener', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ed87c21a-1806-42eb-9c40-0ea4d77ce0e6', N'Star Jump', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'6df3109d-0add-4a86-afbd-0f6854146cd1', N'Chair Crunches', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8430100d-d344-49c9-8296-12c679a87dd4', N'Push-Up to Pike Toe Touch', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'926e5091-c94d-4fac-aa97-1a61631ebc58', N'Lateral Lunge to Single-Leg Hop (Left)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'5d45e7b0-aad8-42ba-a1e3-2067271ae84d', N'Chair Sit Ups', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'5bc1639d-826f-480d-9890-206fd9374269', N'Jumping Jack', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'cdf3f59d-8e62-4c1a-bd36-215fb6194660', N'Forearm Plank Reach', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'bee28886-d5c6-43d4-ad23-2b6e8664eb39', N'Crab Lunge to Squat Jump', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'044b5e86-bc5a-455b-97d7-2d7e7ba26982', N'Plank pike', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ea08a60e-9aac-4f8d-afa2-2db89c469065', N'Alternate Single Leg Raises', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'69eb6bfa-337c-4c31-b6dd-2f8e86fd44e0', N'Superman workout', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2f6c29ce-a17c-4c66-9267-35a09ea5f02a', N'Side Plank Crunch (Left)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'cff99e1c-202f-4f4f-b36c-3bc27366e532', N'Frogger', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'66e9d10d-0efc-4e22-8248-3c29f3cba089', N'Star Crunches', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'dd32c307-7238-47b1-9caa-3fb1b8ac884c', N'Seated Leg Flutters', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'01742b0a-e507-4a4e-a6b6-41f50ad5c1f6', N'Butt Kicker', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f5dbf166-a3a3-406a-9f8a-4cc6e7f5035d', N'Squat Pulse', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b6a27471-a486-4ce3-8e61-4f48c3c695f8', N'Stationary Lunge (Right)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad8ad38a-6644-43e8-a0c2-4ff5527a3988', N'Lateral Lunge to Single-Leg Hop (Right)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'67b7e39c-fc37-4336-8554-5658ffa37e2d', N'Forearm Plank Reach-Out', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'317c47a7-775a-4f2b-a6f4-56bae1d9c80a', N'Boat Hold', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'533fa9e2-3765-457b-afa6-5a281a4c87d4', N'Plank Knee-to-Elbow', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'79ddf369-0507-4178-9160-5b45a210c417', N'Plank Skater', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'19fb330f-1602-4df1-9641-614cc485ec6e', N'High Knee Taps', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'46b7ad5d-767d-4673-ad36-6237fd81b63a', N'Glute Bridge', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'92f41079-a570-432b-a84b-63e910fd3c24', N'Mountain Climber', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'088ab323-7429-45e5-b7e2-6900c999d260', N'Bicycles', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4f212846-0dbe-425e-a21e-695f204474d3', N'Thigh Crunch', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fed6d0e2-07af-4244-9f8f-70d4986ee034', N'Squat to Twisting Crunch', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'd78a5eeb-50c3-418e-9f80-752808ce8902', N'Good Morning workout', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'9ff4dfe9-745d-47f8-bf6e-793776991c54', N'London Bridge', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad3fb429-e500-436d-9b81-7c7c5b5236f4', N' High Knee', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'7c58d4a1-5241-4ebc-b198-7d3bd141d905', N'Squat', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad7435ed-b35b-4a56-9781-7d5039222e1c', N'Toe Touches', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'90d255cc-6fb4-49d6-abb7-84033fb9a99f', N'Stationary Lunge (Left)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f3cf5826-7540-46a2-94d4-853b50d85367', N'Side Plank Crunch (Right)', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4097a95e-f6a3-4954-bf10-85709ce51495', N'Pop Squat', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'03a9c1d5-8a0a-4448-84c6-91af22006657', N'Inchworm to Plank Shoulder', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'c30ec02b-ee93-4041-905d-966e8acd6b8a', N'Shoulder Tap', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'c1bad9e9-932b-495a-903d-997790e6ef0a', N'Airplane Lunge', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', N'Plank', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fe87a1d4-b92f-470c-9925-a4208a247064', N'Shadow Boxing', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b5e9a9a0-75f7-4758-a84e-a67efb91f3c9', N'Plank Jack to Rotation', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fdc5a6a2-7aa3-41c8-9524-bba7f6232520', N'Power Jack', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'0b9b3f9e-5f4c-4589-812d-bf2fb475dd20', N'Reach Ups', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f1296fcc-6441-4f7b-b4eb-c5fd2acb0491', N'Scissor Step', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b9928e37-904e-4bc3-af7b-c9106e936216', N'Skater', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2f4219a9-fb3a-4a0b-bf3c-c9b748582083', N'Seal Jack', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'631ed5b0-b8f9-4494-96e4-ce317928a4f5', N'Burpee', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8cb90193-e8be-4c7a-b318-cfefd061111b', N'Laying Knee Raises', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'322eccd4-f434-4e9f-95ed-d2cccbf59c53', N'Crucifix workout', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f5d8452e-67fa-4cc5-9e5f-d4511e8dd835', N'Toe Tap', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'17fffc70-4e81-421e-b582-d72f797212bb', N'Plank Jack', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'796965b4-02eb-4e5b-97c4-db60b5652f80', N'Seated In & Outs', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'09dbb877-d9d6-454c-915f-de93f48efbc1', N'Jumping Lunge', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4b04f9c0-2884-403d-9a87-e428aed07d94', N'Tuck-Up', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'275da15a-d4d4-4a87-bd7c-e8a4f1bbc35a', N'Sumo Squat with Punch', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2293ec07-d053-40ab-981e-eb1e9d9ba309', N'Fast Feet', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4e8c0003-89a3-474f-9727-f29db4e9b6ac', N'Hand Walk-Out', N'')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ed58b2c3-3090-4775-a6e4-f30e1e539fbb', N'Squat Thrust', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8bb4f613-b60f-4a2e-b8d6-f4fe4e28b342', N'Russian Twist', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'01a4f0f3-b91a-4cea-a945-f7c992a228f7', N'Alternating Toe Touch', N' ')
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'19f414a8-1de7-4293-bdd3-ff12321dfa3a', N'Squat Jump', N' ')
GO

-- ============================================================
-- WorkoutPlans
-- ============================================================
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'Lower Body Strength Workout', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'Complete ABS Workout', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'High-Intensity Interval Training (HIIT) Full Body Bodyweight workout', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'Body Weight Cardio Bootcamp Workout', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'Average Intensity Cardio Workout
', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'High Intensity Strength and Conditioning Workout
', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'High Intensity Cardio Workout', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'Average Intensity Strength and Conditioning Workout
', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'Average intensity cardio workout + Abs', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'High intensity cardio workout + Abs', NULL)
GO

-- ============================================================
-- WorkoutRoutines
-- ============================================================
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2c36b711-accf-46f6-b711-01b6d12e2337', 30, N'9ff4dfe9-745d-47f8-bf6e-793776991c54', 100, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'3c3b1054-70e9-45af-b673-03f7b2da6184', 30, N'f5d8452e-67fa-4cc5-9e5f-d4511e8dd835', 150, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c3d2a8ac-c087-41a4-9eee-064d4a80a9c4', 30, N'5d45e7b0-aad8-42ba-a1e3-2067271ae84d', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', 30, N'2f4219a9-fb3a-4a0b-bf3c-c9b748582083', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 15, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2376b283-0b45-45c8-9bf1-0bc8f12232d3', 20, N'4097a95e-f6a3-4954-bf10-85709ce51495', 250, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b703cd93-b2ba-462e-9f2d-0c6d2ed2a267', 30, N'8cb90193-e8be-4c7a-b318-cfefd061111b', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'54d967de-1e2b-462f-bcc5-1731b07674ad', 30, N'275da15a-d4d4-4a87-bd7c-e8a4f1bbc35a', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'fd521c65-a981-4c87-bb0c-2133834a154f', 30, N'79ddf369-0507-4178-9160-5b45a210c417', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd742c3ce-cca2-4021-8048-24bf76e74043', 30, N'4f212846-0dbe-425e-a21e-695f204474d3', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2549946c-9ab9-4223-ae33-2ce1b582d701', 30, N'03a9c1d5-8a0a-4448-84c6-91af22006657', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f0a9af26-6e9f-4806-81e3-31486e12d2fd', 30, N'c1bad9e9-932b-495a-903d-997790e6ef0a', 200, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'3bf528e6-47b4-4d71-afb0-346d9ad15f09', 50, N'b5e9a9a0-75f7-4758-a84e-a67efb91f3c9', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', 30, N'044b5e86-bc5a-455b-97d7-2d7e7ba26982', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b3610faa-6c43-4c96-b3a4-3cac121e837f', 30, N'ad7435ed-b35b-4a56-9781-7d5039222e1c', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'db9d75ba-15fe-459f-a697-4203bcce522f', 30, N'c30ec02b-ee93-4041-905d-966e8acd6b8a', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'9c32c6a2-e263-45da-9e0d-45448ef46a9e', 30, N'd78a5eeb-50c3-418e-9f80-752808ce8902', 100, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'03f22f9c-5102-4436-b997-462778fd8b0a', 40, N'19fb330f-1602-4df1-9641-614cc485ec6e', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5fef427b-3b02-4125-bbd5-46dc8ac5b974', 30, N'fdc5a6a2-7aa3-41c8-9524-bba7f6232520', 250, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b96a3b56-9d21-47b0-bd2e-48d92c360354', 30, N'46b7ad5d-767d-4673-ad36-6237fd81b63a', 150, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0152dac2-b510-488b-9e20-498dc7119d9b', 30, N'533fa9e2-3765-457b-afa6-5a281a4c87d4', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2c9d71c8-5ef3-45f2-b1ce-4c4ba6f1285a', 45, N'67b7e39c-fc37-4336-8554-5658ffa37e2d', 300, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'4b32e4ce-0098-4f56-b105-4d709ad0aaf7', 30, N'b9928e37-904e-4bc3-af7b-c9106e936216', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 20, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8fc7f762-235f-4104-af5a-4f5e3c99d297', 30, N'dd32c307-7238-47b1-9caa-3fb1b8ac884c', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f25546ba-77a4-455d-be35-53497fe267e5', 30, N'01a4f0f3-b91a-4cea-a945-f7c992a228f7', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0f32358d-8ba9-49e1-b25a-585885f97a1c', 30, N'09dbb877-d9d6-454c-915f-de93f48efbc1', 250, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'28d01353-866c-4c31-b661-5b46c77147d4', 40, N'ad8ad38a-6644-43e8-a0c2-4ff5527a3988', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'98935f6e-bb3f-49cd-b02a-5d12d732efc7', 30, N'53807878-9aef-4678-b37e-07c171af1111', 250, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'24ff6b2f-7112-48a6-ad5a-6128b88c1a29', 30, N'cdf3f59d-8e62-4c1a-bd36-215fb6194660', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f3ca2da5-ca6b-47e1-bb36-6c1474f1da4e', 30, N'8bb4f613-b60f-4a2e-b8d6-f4fe4e28b342', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b9f069cc-4b71-4b01-8a23-73e14b6d1f22', 30, N'146c5578-72e6-4760-ad52-09af79cfb690', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'63d6d229-37e0-4b34-8740-7e255a509055', 45, N'4b04f9c0-2884-403d-9a87-e428aed07d94', 300, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'3ab09958-30e5-46e3-beb3-83be81c13b8f', 20, N'5bc1639d-826f-480d-9890-206fd9374269', 300, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'3212d30a-1414-467f-9a49-86f38adeb4aa', 30, N'322eccd4-f434-4e9f-95ed-d2cccbf59c53', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c1c943da-f53f-48aa-9713-8848a9f565ff', 30, N'631ed5b0-b8f9-4494-96e4-ce317928a4f5', 300, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'da7c176f-0d22-424d-b50d-8922514f9d55', 20, N'b9928e37-904e-4bc3-af7b-c9106e936216', 200, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'996714b6-1f00-4a93-abb9-8b4ae13fa3c5', 45, N'ed58b2c3-3090-4775-a6e4-f30e1e539fbb', 200, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2d09fbec-cbe8-4eb0-8e25-8b4c7d899f79', 40, N'796965b4-02eb-4e5b-97c4-db60b5652f80', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'fa8c787d-9b4c-4673-8072-8efb129ab3b8', 30, N'01742b0a-e507-4a4e-a6b6-41f50ad5c1f6', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 30, N'f5d8452e-67fa-4cc5-9e5f-d4511e8dd835', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 30, N'92f41079-a570-432b-a84b-63e910fd3c24', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b697839c-37bf-4caf-9ad4-976acb588edb', 30, N'f5dbf166-a3a3-406a-9f8a-4cc6e7f5035d', 250, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 30, N'5bc1639d-826f-480d-9890-206fd9374269', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'242d7be5-3bf8-439a-9327-a0937c54269f', 30, N'bee28886-d5c6-43d4-ad23-2b6e8664eb39', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'fb1f004b-d5ee-4d26-a506-a5ab8f154aaf', 45, N'b6a27471-a486-4ce3-8e61-4f48c3c695f8', 150, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e16eeaf7-e81b-407a-9c72-a5c386c08a2c', 30, N'69eb6bfa-337c-4c31-b6dd-2f8e86fd44e0', 150, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'88dd316d-dda8-4ec0-b45e-aad8ccdbd2b9', 45, N'cff99e1c-202f-4f4f-b36c-3bc27366e532', 250, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'72fed98a-10ba-4f7e-a2e0-ad756faf3f2d', 40, N'8430100d-d344-49c9-8296-12c679a87dd4', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5b86c0e1-c0ec-4b69-a1e5-b13b160b459f', 20, N'f1296fcc-6441-4f7b-b4eb-c5fd2acb0491', 250, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'23a80a9f-c33d-4b75-86ee-b150738a5826', 30, N'4e8c0003-89a3-474f-9727-f29db4e9b6ac', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'9b86c30c-65c0-451d-9a90-b413d9e6479a', 30, N'7c58d4a1-5241-4ebc-b198-7d3bd141d905', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5c62ce83-5879-44a6-b0fe-b4dcdacb8adb', 30, N'66e9d10d-0efc-4e22-8248-3c29f3cba089', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'af0f76d7-afdd-49d3-a8e1-c1c04e52cc97', 40, N'5bc1639d-826f-480d-9890-206fd9374269', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'1db5dfca-0559-4390-9a2d-c3eaf40bdc9c', 40, N'f3cf5826-7540-46a2-94d4-853b50d85367', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'7787d009-1d02-4192-8c44-c3f00ee5c349', 30, N'ed87c21a-1806-42eb-9c40-0ea4d77ce0e6', 150, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 60, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'648f7a9f-76c7-4355-b6db-c7ee54c35a5e', 30, N'fe87a1d4-b92f-470c-9925-a4208a247064', 150, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0953a2e6-d707-43bb-a8ff-c9d2b891e53e', 30, N'ad3fb429-e500-436d-9b81-7c7c5b5236f4', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'df0ca45f-1096-4c16-a1ef-ca9ac478a4bb', 60, N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2a0eec22-7167-445b-bcbe-cb57beaa0068', 30, N'088ab323-7429-45e5-b7e2-6900c999d260', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0129c9ce-9bea-4995-8589-cd0b721005f3', 40, N'926e5091-c94d-4fac-aa97-1a61631ebc58', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0ed0f548-94f2-4912-965d-d9a2275c2283', 45, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'be89bc31-f6f3-4ad4-bd9f-dea274d7373e', 30, N'2293ec07-d053-40ab-981e-eb1e9d9ba309', 200, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b53cf752-3175-4697-b058-e09e6e654762', 30, N'17fffc70-4e81-421e-b582-d72f797212bb', 250, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'38a8603c-2472-4d9b-9a05-e476bed2a2f5', 30, N'6df3109d-0add-4a86-afbd-0f6854146cd1', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8ef1b706-bf6c-456d-add2-e5a1ffa48fd5', 40, N'ea08a60e-9aac-4f8d-afa2-2db89c469065', 200, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'672c2a51-0734-4c49-8456-e6b105fecd14', 40, N'2f6c29ce-a17c-4c66-9267-35a09ea5f02a', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a683eb14-6327-4a06-a061-e7bb9379ee11', 30, N'09dbb877-d9d6-454c-915f-de93f48efbc1', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'10611b83-ba06-446c-bda2-eab811c475e0', 45, N'90d255cc-6fb4-49d6-abb7-84033fb9a99f', 150, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'487803cf-a72e-4a59-87fa-edc0cefc6771', 40, N'317c47a7-775a-4f2b-a6f4-56bae1d9c80a', 150, 1, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'6cffb12f-453c-4a1c-8754-f4c37e4e4775', 30, N'7c58d4a1-5241-4ebc-b198-7d3bd141d905', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'af3688ea-45a2-488e-a53a-f5bd3fec0eb6', 30, N'0b9b3f9e-5f4c-4589-812d-bf2fb475dd20', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'972719b0-390e-4fa5-ba95-f8ff9393fa01', 40, N'fed6d0e2-07af-4244-9f8f-70d4986ee034', 250, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'59be2628-20c0-45dd-a03e-fe45c0247f44', 30, N'bb9a9c34-0c71-4044-a1d0-0b168e7d3634', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'118634e8-7f00-41ac-b1b7-ffd53e683a47', 30, N'275da15a-d4d4-4a87-bd7c-e8a4f1bbc35a', NULL, NULL, 1)
GO

-- ============================================================
-- WorkoutRoutineOnPlans
-- ============================================================
SET IDENTITY_INSERT [dbo].[WorkoutRoutineOnPlans] ON
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'b3610faa-6c43-4c96-b3a4-3cac121e837f', 1)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'4b32e4ce-0098-4f56-b105-4d709ad0aaf7', 3)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'6cffb12f-453c-4a1c-8754-f4c37e4e4775', 4)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 5)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 6)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 7)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'4b32e4ce-0098-4f56-b105-4d709ad0aaf7', 9)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'6cffb12f-453c-4a1c-8754-f4c37e4e4775', 10)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 11)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 12)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'7787d009-1d02-4192-8c44-c3f00ee5c349', 13)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'be89bc31-f6f3-4ad4-bd9f-dea274d7373e', 14)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'0953a2e6-d707-43bb-a8ff-c9d2b891e53e', 15)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'5fef427b-3b02-4125-bbd5-46dc8ac5b974', 16)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'3c3b1054-70e9-45af-b673-03f7b2da6184', 17)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'23a80a9f-c33d-4b75-86ee-b150738a5826', 19)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'9b86c30c-65c0-451d-9a90-b413d9e6479a', 20)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'0f32358d-8ba9-49e1-b25a-585885f97a1c', 21)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'337b4db1-ef95-4aa5-8f69-48a80c66c6a9', N'2c36b711-accf-46f6-b711-01b6d12e2337', 23)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'b3610faa-6c43-4c96-b3a4-3cac121e837f', 24)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'4b32e4ce-0098-4f56-b105-4d709ad0aaf7', 25)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 26)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 27)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 28)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'4b32e4ce-0098-4f56-b105-4d709ad0aaf7', 29)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 30)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 31)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'7787d009-1d02-4192-8c44-c3f00ee5c349', 32)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'0953a2e6-d707-43bb-a8ff-c9d2b891e53e', 33)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'3c3b1054-70e9-45af-b673-03f7b2da6184', 34)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'9b86c30c-65c0-451d-9a90-b413d9e6479a', 35)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'942ae4af-8cdb-4052-9b89-23aef8a4345f', N'2c36b711-accf-46f6-b711-01b6d12e2337', 36)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 37)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'f25546ba-77a4-455d-be35-53497fe267e5', 41)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'0152dac2-b510-488b-9e20-498dc7119d9b', 42)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 43)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 44)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 45)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'f25546ba-77a4-455d-be35-53497fe267e5', 48)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'0152dac2-b510-488b-9e20-498dc7119d9b', 49)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 50)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 51)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'5b86c0e1-c0ec-4b69-a1e5-b13b160b459f', 52)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'3ab09958-30e5-46e3-beb3-83be81c13b8f', 53)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'da7c176f-0d22-424d-b50d-8922514f9d55', 55)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'2376b283-0b45-45c8-9bf1-0bc8f12232d3', 58)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ecec5fe-b447-47a8-8547-e7654a949d52', N'df0ca45f-1096-4c16-a1ef-ca9ac478a4bb', 59)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 62)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'f25546ba-77a4-455d-be35-53497fe267e5', 64)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'0152dac2-b510-488b-9e20-498dc7119d9b', 65)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 66)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 67)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'27bed952-5a75-4f4c-bd2c-9006f02d7b29', 68)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'f25546ba-77a4-455d-be35-53497fe267e5', 69)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'0152dac2-b510-488b-9e20-498dc7119d9b', 71)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 72)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 73)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'2376b283-0b45-45c8-9bf1-0bc8f12232d3', 74)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 75)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'df0ca45f-1096-4c16-a1ef-ca9ac478a4bb', 76)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 77)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'3ab09958-30e5-46e3-beb3-83be81c13b8f', 78)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 79)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1a6fdbed-481e-4c2e-b0fc-a656dc5e9d8e', N'2c36b711-accf-46f6-b711-01b6d12e2337', 80)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 81)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'242d7be5-3bf8-439a-9327-a0937c54269f', 83)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'c9972e8d-b5bd-4400-a9c6-35d926f47620', 84)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 85)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 86)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 87)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'242d7be5-3bf8-439a-9327-a0937c54269f', 88)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'c9972e8d-b5bd-4400-a9c6-35d926f47620', 91)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 92)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 93)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'54d967de-1e2b-462f-bcc5-1731b07674ad', 94)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 96)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'fd521c65-a981-4c87-bb0c-2133834a154f', 97)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'98935f6e-bb3f-49cd-b02a-5d12d732efc7', 98)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'e16eeaf7-e81b-407a-9c72-a5c386c08a2c', 99)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'0ed0f548-94f2-4912-965d-d9a2275c2283', 100)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'648f7a9f-76c7-4355-b6db-c7ee54c35a5e', 101)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'9c32c6a2-e263-45da-9e0d-45448ef46a9e', 103)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'b96a3b56-9d21-47b0-bd2e-48d92c360354', 104)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'c1c943da-f53f-48aa-9713-8848a9f565ff', 106)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'0ed0f548-94f2-4912-965d-d9a2275c2283', 107)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'24ff6b2f-7112-48a6-ad5a-6128b88c1a29', 108)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'f3ca2da5-ca6b-47e1-bb36-6c1474f1da4e', 109)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c9972e8d-b5bd-4400-a9c6-35d926f47620', N'd742c3ce-cca2-4021-8048-24bf76e74043', 110)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 112)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'242d7be5-3bf8-439a-9327-a0937c54269f', 113)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'c9972e8d-b5bd-4400-a9c6-35d926f47620', 114)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 115)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 116)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 117)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'242d7be5-3bf8-439a-9327-a0937c54269f', 118)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'c9972e8d-b5bd-4400-a9c6-35d926f47620', 120)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 122)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 124)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'54d967de-1e2b-462f-bcc5-1731b07674ad', 125)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 126)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'98935f6e-bb3f-49cd-b02a-5d12d732efc7', 128)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 129)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'e16eeaf7-e81b-407a-9c72-a5c386c08a2c', 130)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 131)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'648f7a9f-76c7-4355-b6db-c7ee54c35a5e', 132)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 133)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'9c32c6a2-e263-45da-9e0d-45448ef46a9e', 137)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'c1c943da-f53f-48aa-9713-8848a9f565ff', 138)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'0ed0f548-94f2-4912-965d-d9a2275c2283', 139)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac', N'f3ca2da5-ca6b-47e1-bb36-6c1474f1da4e', 140)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 141)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'118634e8-7f00-41ac-b1b7-ffd53e683a47', 142)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'db9d75ba-15fe-459f-a697-4203bcce522f', 143)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 144)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 145)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 146)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'118634e8-7f00-41ac-b1b7-ffd53e683a47', 147)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'db9d75ba-15fe-459f-a697-4203bcce522f', 148)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'a683eb14-6327-4a06-a061-e7bb9379ee11', 149)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 150)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'b53cf752-3175-4697-b058-e09e6e654762', 151)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 152)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'c1c943da-f53f-48aa-9713-8848a9f565ff', 153)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 155)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'f0a9af26-6e9f-4806-81e3-31486e12d2fd', 157)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'0ed0f548-94f2-4912-965d-d9a2275c2283', 158)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'54d967de-1e2b-462f-bcc5-1731b07674ad', 160)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 161)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'b697839c-37bf-4caf-9ad4-976acb588edb', 162)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 163)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'808b11ba-9202-4ff5-ab39-037b74dd1241', N'7787d009-1d02-4192-8c44-c3f00ee5c349', 164)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 165)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'b9f069cc-4b71-4b01-8a23-73e14b6d1f22', 166)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'59be2628-20c0-45dd-a03e-fe45c0247f44', 167)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 168)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 169)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'21ef5d09-09d4-494d-95e6-9ca316ae0363', 170)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'b9f069cc-4b71-4b01-8a23-73e14b6d1f22', 171)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'59be2628-20c0-45dd-a03e-fe45c0247f44', 173)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 174)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 175)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'10611b83-ba06-446c-bda2-eab811c475e0', 176)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 178)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'fb1f004b-d5ee-4d26-a506-a5ab8f154aaf', 179)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 180)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'996714b6-1f00-4a93-abb9-8b4ae13fa3c5', 181)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 182)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'2c9d71c8-5ef3-45f2-b1ce-4c4ba6f1285a', 183)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 184)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'88dd316d-dda8-4ec0-b45e-aad8ccdbd2b9', 185)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'7da5ea76-97b4-4a72-8371-0b3cbf162a96', 186)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'17192668-4400-4c7c-a931-118e4c9986a3', N'63d6d229-37e0-4b34-8740-7e255a509055', 187)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'975b411a-c3ca-4aaf-956d-06eecbb5374b', 188)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'fa8c787d-9b4c-4673-8072-8efb129ab3b8', 189)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'2549946c-9ab9-4223-ae33-2ce1b582d701', 190)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 191)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 192)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'975b411a-c3ca-4aaf-956d-06eecbb5374b', 193)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'fa8c787d-9b4c-4673-8072-8efb129ab3b8', 194)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'2549946c-9ab9-4223-ae33-2ce1b582d701', 195)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'd4a0c370-3fbd-4c6c-aac5-919dcad99812', 196)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 198)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'28d01353-866c-4c31-b661-5b46c77147d4', 199)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 200)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'0129c9ce-9bea-4995-8589-cd0b721005f3', 201)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 202)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'972719b0-390e-4fa5-ba95-f8ff9393fa01', 203)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 204)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'1db5dfca-0559-4390-9a2d-c3eaf40bdc9c', 205)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 206)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'672c2a51-0734-4c49-8456-e6b105fecd14', 207)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 209)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'3bf528e6-47b4-4d71-afb0-346d9ad15f09', 210)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 212)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'975b411a-c3ca-4aaf-956d-06eecbb5374b', N'72fed98a-10ba-4f7e-a2e0-ad756faf3f2d', 214)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'03f22f9c-5102-4436-b997-462778fd8b0a', 216)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'fa8c787d-9b4c-4673-8072-8efb129ab3b8', 217)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'af0f76d7-afdd-49d3-a8e1-c1c04e52cc97', 219)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'2d09fbec-cbe8-4eb0-8e25-8b4c7d899f79', 220)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 221)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'03f22f9c-5102-4436-b997-462778fd8b0a', 222)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'fa8c787d-9b4c-4673-8072-8efb129ab3b8', 223)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'af0f76d7-afdd-49d3-a8e1-c1c04e52cc97', 224)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'2d09fbec-cbe8-4eb0-8e25-8b4c7d899f79', 225)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'490b3c04-d87a-4ceb-a418-c595d243d5e5', 226)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'f3ca2da5-ca6b-47e1-bb36-6c1474f1da4e', 227)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 228)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'c3d2a8ac-c087-41a4-9eee-064d4a80a9c4', 229)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 230)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'38a8603c-2472-4d9b-9a05-e476bed2a2f5', 231)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 232)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'b703cd93-b2ba-462e-9f2d-0c6d2ed2a267', 233)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 234)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'af3688ea-45a2-488e-a53a-f5bd3fec0eb6', 235)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 236)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'5c62ce83-5879-44a6-b0fe-b4dcdacb8adb', 237)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 240)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'2a0eec22-7167-445b-bcbe-cb57beaa0068', 242)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 243)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'487803cf-a72e-4a59-87fa-edc0cefc6771', 244)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 245)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'8fc7f762-235f-4104-af5a-4f5e3c99d297', 246)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 247)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'3212d30a-1414-467f-9a49-86f38adeb4aa', 248)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'e1ec5c1a-7a2d-4862-9f81-4eb9bde52bfd', 249)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'adaa5e89-c3e8-462a-a66d-0692702feb62', N'8ef1b706-bf6c-456d-add2-e5a1ffa48fd5', 250)
GO
SET IDENTITY_INSERT [dbo].[WorkoutRoutineOnPlans] OFF
GO

-- ============================================================
-- CoachPreferredWorkoutPlans
-- ============================================================
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'808b11ba-9202-4ff5-ab39-037b74dd1241')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'823563a3-72d0-4ab8-9047-7ccf94c652aa', N'808b11ba-9202-4ff5-ab39-037b74dd1241')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'37a57061-9699-4889-b94d-358da710ae4d', N'adaa5e89-c3e8-462a-a66d-0692702feb62')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'9a2425db-e039-4c2a-b3db-eec367252103', N'975b411a-c3ca-4aaf-956d-06eecbb5374b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'17192668-4400-4c7c-a931-118e4c9986a3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'823563a3-72d0-4ab8-9047-7ccf94c652aa', N'17192668-4400-4c7c-a931-118e4c9986a3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'4dedec63-9288-440e-8d4f-909f047eb6f5', N'942ae4af-8cdb-4052-9b89-23aef8a4345f')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'3f615817-8583-418a-8801-21bbdd869750', N'c9972e8d-b5bd-4400-a9c6-35d926f47620')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c602464d-78a1-4494-b24d-2641456a8824', N'c9972e8d-b5bd-4400-a9c6-35d926f47620')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5bcf3bd1-e163-4130-b53e-79ce34bfbd5c', N'c9972e8d-b5bd-4400-a9c6-35d926f47620')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7cedf3be-6e74-43b2-9caf-84d707cf95f0', N'14a9d3fc-f2de-4daa-b789-a5b29923b0ac')
GO

