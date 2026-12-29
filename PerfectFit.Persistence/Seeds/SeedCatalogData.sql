-- PerfectFit Catalog Seed Data (FK-ordered for SQL Server)
-- Run after applying EF Core migrations (dotnet ef database update).
-- Excludes all user/account/activity/session tables.
-- Generated deterministically: 7-day meal plans, Phase 3 PPL A/B + conditioning workouts, fictional coaches.
SET NOCOUNT ON;
GO

-- ============================================================
-- Foods
-- ============================================================
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', N'A cup of broccoli (cooked, roasted, steamed)', 6, 3, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e7a5d153-0224-49d3-b9cd-d39d5b975264', N'A cup of cooked quinoa', 39, 8, 2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', N'Almond Butter (1 tbsp)', 3, 3.4, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'819b956c-68a1-4414-95df-407f58a1af1b', N'Apple (Medium size)', 25, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', N'Arugula (1 cup)', 0.36, 0.26, 0.07)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', N'Asparagus (1 cup / cooked, boiled, drained)', 3.7, 2.16, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'284092c4-4b93-4e99-bb46-501c5eb12d83', N'Avocado', 9, 2, 15)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd3d77240-759c-4de7-8784-8ce90e38447c', N'Avocado (1/2)', 4.5, 1, 7.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'efa28b25-29de-46cc-a7e6-448e195e2c1e', N'Baked Chicken (5-7 ounce)', 0, 54, 3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', N'Baked Cod', 0.1, 4.8, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bbac70a2-5547-42fb-89ad-67925afd5fc7', N'Baked Salmon (3-5 Ounce)', 0, 23, 10.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'32022197-60ed-48ae-a398-f56487fc7b3c', N'Banana (1/2 sliced)', 13.5, 0.65, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a419ef64-81f5-4a8f-9686-a645def973c8', N'Black Beans (1/2 cup)', 22, 8, 0.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', N'Blackberries (1 cup)', 14, 2, 0.7)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', N'Blueberries (1 cup)', 21, 1.1, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'43125318-b932-48e2-ad1a-d2f0b18b2922', N'Brown Rice (1 cup / cooked)', 45, 5, 1.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'dd50a682-8a3f-40af-824e-1a4077e77fe8', N'Butter (1 tsp)', 0, 0, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'3fe6818e-b17f-4704-843d-c2f89cc50681', N'Canned Tuna (5 ounce)', 0, 20, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e6391c3a-daeb-42f8-9f32-a3f93a81a0e2', N'Cashew Butter (1 tbsp)', 4.4, 2.8, 8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd320afa7-8a77-43c4-9303-758e68b1523a', N'Celery (1 cup)', 3, 0.1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', N'Cheddar Cheese (1 ounce)', 0.4, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', N'Cherry Tomatoes (1 cup)', 5.84, 1.31, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7895a140-2778-43a3-b0b3-cd711d207bca', N'Chia seeds (100 grams)', 42, 17, 31)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7359b207-2979-4997-9347-13b86b1ffdf3', N'Chicken (5 oz, cooked)', 0, 38, 20)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', N'Chickpeas', 61, 19, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', N'Chipotle Burrito (1 bowl)', 7, 32, 42)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b5db10ff-55b5-45b6-8fbc-ea86d50bbe58', N'Chopped Garlic', 1, 0.2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4249d515-b57c-4d5e-be0b-8992b4fc3b03', N'Chopped Onion', 1.01, 0.09, 0.01)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f9a4fba7-7a24-4eee-a4a5-29fd417d0893', N'Chopped White Onion (1 cup or 3-5 ounce)', 9.3, 1.1, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'1005397d-1e4d-486d-b9dd-b093289567d1', N'Cinnamon (1 tsp)', 2.1, 0.1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'ca56c07e-b903-4c0c-8e42-464ab473978f', N'Corn Tortilla', 45, 6, 2.9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', N'Cottage Cheese (1 cup)', 7.6, 25, 5.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f925b947-7012-469a-a667-b0d1bd042333', N'Crushed Tomatoes (1 cup)', 10, 3, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'9598f551-0d39-4274-899d-41ddccdaaad0', N'Cucumber (Medium size)', 6, 3, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', N'Egg (Fried, Boiled)', 1.1, 13, 11)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', N'Eggplant (1 cup / cooked)', 8.39, 0.8, 3.89)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'344eb7bb-ca54-41ec-b768-2feb87593494', N'Ezekiel Bread', 15, 4, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'29cc9bd5-ccee-4a77-84f7-e2500876a586', N'Feta cheese (1 ounce)', 1.2, 4, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2ba246c5-f190-53b1-9da3-098b9c60cafd', N'Firm Tofu (1 cup)', 4.3, 21.8, 11)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'267bbbbc-c721-4c41-bec2-1d95e64144a4', N'Full-fat plain yogurt (100 grams)', 4.7, 3.5, 3.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', N'Goat Cheese (1 ounce)', 0.1, 6, 8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'50ae09bc-f7b3-4919-b32a-8769744aad95', N'Grapes (1 cup)', 16, 0.6, 0.3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'77db1a10-d417-5a71-8439-1af19855571e', N'Greek Yogurt Parfait', 28, 17, 4.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'95d061ce-3c3c-4627-93c6-17a5516c6f21', N'Green Apple (1 pc)', 25, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', N'Green Salad', 1.8, 0.8, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'278e0a25-f280-4df4-a980-f97c5e90e64f', N'Grilled Chicken (4-7 ounce)', 0.1, 23, 15)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'eaa79892-3d04-4d76-ae33-5110cdf36040', N'Grilled Shrimp (1 ounce)', 2, 15, 11)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'369ac882-826a-4e42-8201-a166522597ac', N'Ground Turkey (1 ounce)', 0, 8, 3)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', N'Hemp seeds (1 tbsp)', 1.73, 1.83, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bcd29789-2f53-4c87-add4-042b30c42c3d', N'Hummus (1 tbsp)', 2.1, 1.2, 1.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'85e3129c-99f9-42cf-b2ba-6b4ae101db89', N'Jalapeño pepper (1 pc)', 0.9, 0.1, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'479eb7e9-3063-4e44-a96a-31420204d798', N'Kale (1 cup)', 6, 2.9, 0.6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', N'Kidney Beans (1/2 cup)', 55, 21.5, 0.75)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'805d944e-33fa-4bdc-9368-ae809866da1b', N'Leaf vegetable (1 cup)', 1.1, 0.9, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'1758ed47-bfb5-5295-b153-735918483e98', N'Lean Beef Steak (5 oz)', 0, 36, 14)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'89ee3120-c4d2-4805-9798-a10543be5d4c', N'Lentils (1/2 cup)', 23, 9, 0.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', N'Mayonnaise (1 tbsp)', 0.1, 0.1, 10)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'187ef720-c86a-5129-b500-5b1688a4dae9', N'Mixed Nuts (1/4 cup)', 7, 5.5, 18)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', N'Mozzarella (1 ounce; 28 grams)', 1, 6, 6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c275a95a-cae4-43e7-8a28-8c93c074a880', N'Muenster Cheese (1 ounce)', 0.3, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'8b11b01f-9272-4dbd-a469-9f8371600b30', N'Mushrooms (1 cup)', 2.3, 2.2, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'13e20f59-2576-46b0-ab47-2c4635cada1a', N'Natural Peanut Butter (1 tbsp)', 6, 8.23, 7.95)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'aba5a58b-6100-490b-970b-9aaf575e8616', N'Oatmeal cooked (1 cup)', 27, 5, 2.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2dab8cba-b93d-4452-83b2-4db81a4e0950', N'Parmesan Cheese (1 tbsp)', 0.2, 1.9, 1.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a93c18f9-de7c-4243-b250-1a10f6422e69', N'Pesto (1 tbsp)', 1.2, 1.8, 8.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'a9f7d5fb-2966-4745-b656-eca12d2129c3', N'Plain Greek Yogurt (7 ounce)', 7, 18, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'fa2399cd-3b9e-4f55-a12f-e454bbb49f63', N'Protein powder (1 scoop)', 6, 30, 1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', N'Raspberries (1 cup)', 15, 1.5, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'849e9965-6092-4080-9b1f-5dbd33074d66', N'Red Peppers (1 cup)', 6.04, 0.85, 0.18)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', N'Roasted Brussels sprouts', 11.08, 3.4, 0.78)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'89824cea-06f6-4f28-b45e-c39e75e90054', N'Roasted Butternut squash (1 cup)', 22, 2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'50ec899b-8861-47fa-ad9c-77803910c974', N'Salmon Sashimi (1 slice)', 0, 6, 2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'58aca878-3708-4597-9c91-0cc28d883626', N'Salsa (1 tbsp)', 7, 1.5, 0.2)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', N'Shredded Carrots', 7, 0.3, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'27e5b17c-5dd9-48c6-9901-a74408cc2dbd', N'Shredded Cheese (1 ounce)', 0.4, 7, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'77a92037-b47b-4ac1-aa8a-2bc5b7b97df6', N'Slice of bread', 6, 1.1, 0.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'9468fd1e-e90f-4c77-92d8-62a731273fec', N'Sliced Almonds (1/4 cup)', 6, 6, 16)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', N'Sliced Strawberries (1 cup)', 11, 1, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4a03dc72-63cd-46f1-bad2-73075715502d', N'Spinach (1 cup / cooked)', 7, 5.35, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', N'Sweet Potato (1 cup / frozen, cooked, baked, without salt)', 41, 3.01, 0.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', N'Sweet corn (1/2 cup /cooked)', 14.65, 2.48, 0.91)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', N'Tomato (1 slice)', 0.8, 0.2, 0)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b0f2783f-787e-4ca7-b382-1ab0bf4f1661', N'Unsweetened coconut (15 grams)', 4, 1, 9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2f6d2b0e-064b-413d-ba64-71b893f90d7b', N'Vegetable Roll (1 pc)', 12, 2, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'3cabc7f7-67ef-4665-978f-c2d3cf9da34c', N'Wheat Bread (1 slice)', 12, 3.6, 0.9)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7f9b39c6-1822-5213-a2c0-c015abf274eb', N'Whey Protein Shake (1 scoop)', 3, 24, 1.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', N'White Beans (1 cup / cooked)', 44, 17, 0.6)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'279b4c51-49e5-5e41-a777-02e340a7cf59', N'White Rice (1 cup, cooked)', 45, 4.3, 0.4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', N'Whole-Grain Toast (1 slice)', 15, 4, 1.1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', N'Whole-Wheat Pasta (1 cup)', 37, 7.5, 0.8)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'7f23017d-8d14-453f-9c52-391f47cda810', N'Whole-grain wrap', 30, 6, 4.5)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b9140f29-b404-492d-a637-52e2d047021d', N'Whole-wheat Pita (1 pc, 1 whole)', 24.4, 5.5, 4)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'2cfab4db-79fb-420c-85ef-ae837664fcca', N'Whole-wheat Tortilla (1 pc)', 23, 3.5, 1)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'b886aa83-498f-463d-8a36-c06a8545243f', N'Wild Rice (1 cup / cooked)', 120, 24, 1.7)
GO
INSERT [dbo].[Foods] ([FoodID], [Name], [Carbohydrates], [Proteins], [Fats]) VALUES (N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', N'Wild-caught Salmon', 0, 22, 5)
GO

-- ============================================================
-- MealPlans
-- ============================================================
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'7590697f-7e5a-4d8e-817d-03f444128294', N'The Fresh Diet', N'Balanced daily portions from every food group, designed for steady energy and simple meal prep.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'f9949cea-bad1-4629-a720-07801701c3d9', N'Sakar Life', N'Fresh, whole-food meals built around leafy greens, plant proteins, and colorful produce.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016', N'Clean Eats', N'Minimally processed, whole natural ingredients free from refined sugars and additives.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321', N'Ultra Foods', N'A practical 7-day weekly meal plan tailored for busy schedules and consistent healthy eating.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'53011172-fa02-461e-95c2-54512f084c90', N'Hello Fresh', N'Performance-focused daily meals with quality proteins and slow-digesting carbohydrates for athletes.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4', N'Skinny Eats', N'Lighter, produce-forward meals emphasizing lean protein, vegetables, and lower overall calories.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'1f1e7e51-f647-4d56-9a46-aae1c992ec24', N'Your Fresh Foods', N'Seasonal meals and snacks structured to help build sustainable, healthy nutrition habits.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16', N'Nutrifit', N'Heart-healthy weekly plan featuring fatty fish, fiber-rich grains, legumes, and healthy fats.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'eedc0825-b8f4-45d1-8102-e24c03366980', N'Your Fit Meals', N'Clean-eating weekly rotation focusing on whole grains, lean cuts, and fresh vegetables.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'73039b3a-d923-45e7-8f28-ee4166ab9f4c', N'Fit Caters', N'Consistent athletic nutrition built to support training volume and daily recovery.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'c027862f-a205-5f8f-a0fe-717a511a74b1', N'Lean Bulk Blueprint', N'Calorie-surplus, high-protein 7-day plan designed to maximize muscle gain with minimal fat.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee', N'High-Protein Cut', N'High-satiety, protein-first meals keeping calories controlled while preserving lean mass.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa', N'Mediterranean Balance', N'Whole grains, salmon, legumes, olive-rich fats, and crisp vegetables across every day of the week.', NULL)
GO
INSERT [dbo].[MealPlans] ([MealPlanID], [Name], [Description], [ImageURL]) VALUES (N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94', N'Plant-Powered Fuel', N'Complete plant-forward nutrition centered on tofu, beans, lentils, quinoa, nuts, and fresh fruit.', NULL)
GO

-- ============================================================
-- Meals (Full 7-Day Coverage: DayOfWeek 0..6)
-- ============================================================
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f59bd2f8-5db0-5f5e-ba72-524326340c7a', 0, 0, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c7ea3438-2dd9-561c-ae64-b33777cbe4b9', 1, 0, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd2d321c2-d880-5ae5-bea7-269b49c4a66e', 3, 0, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f00c7c74-f02d-5393-9c64-d257b176e355', 0, 1, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b434323d-0da5-531b-9eb6-31658a597fb6', 1, 1, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0532ab92-7b81-5efb-9ea3-2c49e6abda0d', 3, 1, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c8035762-07d0-5997-8a2f-ac5c6714ad5a', 0, 2, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'58cf8c31-8b71-5a2d-a6e5-a87bc514947b', 1, 2, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8d85069e-459f-5b68-be90-786d533a43d4', 3, 2, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'53995376-3f6f-5744-a205-2a028c95caa2', 0, 3, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'42b0c056-ec71-58e9-95ff-f620920974d1', 1, 3, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0b8c6f53-4895-5ff6-84b3-374444f29708', 3, 3, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ffd750bf-54c0-50c2-a0bb-f9249fc24f4a', 0, 4, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'66ea7dc1-bc27-50f3-954a-4c16db8171ba', 1, 4, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'95882cfc-3557-5c41-b8f5-07440be0bf37', 3, 4, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'51ec1292-b705-5ce2-95e4-dd2baacc8b36', 0, 5, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5d60ca67-a51f-5ca9-8766-2b810e743d6e', 1, 5, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9578487c-c10a-5cc5-913d-3dab62ace836', 3, 5, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8d7f90ae-5434-5445-8446-29705c0a175a', 0, 6, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'cc475532-e362-591f-9b35-40e6db370abc', 1, 6, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c124b643-7f1f-59e3-b854-e8e86a70f14d', 3, 6, N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'aa2f581b-9f6c-5075-9840-ace0dfbc9549', 0, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'788fb9da-3dd2-5386-b18d-9776723c49dd', 1, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e925c951-369b-5157-8615-aa9160be269b', 2, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'def78937-25ea-5b4f-963d-9fb260477666', 3, 0, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4e5a6c94-8d0a-597c-ba66-8dbdaa25a84b', 0, 1, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a76c6bb2-bf48-5ce6-8ac4-8ae532f96cbd', 1, 1, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5c219680-b4bb-5b99-8d18-2722126f2a7e', 2, 1, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd6ecff82-3952-58e4-a157-3878d940d908', 3, 1, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1ce53467-c95a-5708-8220-2373ebe28817', 0, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd42ccd85-23de-5fe3-bc08-38ed5baef91e', 1, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5b035714-7dd6-58d7-af7e-d023f383bd22', 2, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'17e21b24-37d8-5b1c-ab9d-1702650bc0e1', 3, 2, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e89dfae6-e4ce-560f-8782-57dff1a355fb', 0, 3, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ec05673e-3b2e-56e6-9a7d-ff547b56a1f2', 1, 3, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fec2e134-9cbc-59f1-92fb-6c8f7944e1e5', 2, 3, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'53cacec8-7cc2-5c2f-a718-88af49ccd27c', 3, 3, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'53f394af-3dd7-5bd1-b101-6fe30752de80', 0, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f91e84c3-2ccd-522d-a946-af7da7aa122b', 1, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'529bd54f-5991-5fc0-a7f0-4556f08a8042', 2, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'01bc8e68-021c-53d5-9d4a-b76b77efc53a', 3, 4, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'efe1af9f-a574-5401-a664-c82c1dcc900f', 0, 5, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'243d04b5-c930-56a2-9ad7-fcabd69ac3d1', 1, 5, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dc446886-a8fe-5bad-a471-f01bca1ab331', 2, 5, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f32bbda2-6e85-5bbb-ab62-88c929551dce', 3, 5, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'15a42d67-e2c2-5ac3-90df-1873fa0f5436', 0, 6, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'821693b3-15c5-5d54-9147-6e123d2a064c', 1, 6, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'864d65e2-f173-5180-9af6-580e8c69d0d1', 2, 6, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dc22d328-3b76-54d0-b469-9dded91ed89d', 3, 6, N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4a22e643-14a7-5bdd-b105-a42cde786c32', 0, 0, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'cc8c4bbf-1b7c-50f4-b608-d6ff97cdfa33', 1, 0, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3db90f4a-b0aa-5a2b-946b-8c4b9a37a584', 3, 0, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1ed9f7f4-7d60-596a-a80b-e1d2698e843b', 0, 1, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'36c26995-f4bf-503e-9c36-365eba2798bb', 1, 1, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5c6600b2-eaa9-51b0-bb94-ffc7f5cdd3af', 3, 1, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'afef6643-ade3-55cf-a672-c47c92e5b4ce', 0, 2, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b699c0a3-ff75-5d52-b3a9-ff60329d42f4', 1, 2, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'00fa1a8e-9e51-5015-8333-ed86d97e3872', 3, 2, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fce04bee-f089-5653-a943-5649a7c3200e', 0, 3, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd0a082c4-ea21-510c-8c32-0f9cd687feda', 1, 3, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'13b8a7fb-7e20-595b-98c8-e2d74abafac1', 3, 3, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8ad5b97d-738c-55f1-b352-63bb27f32664', 0, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'513fc195-3796-516b-acd9-a6c0c9c54450', 1, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7dffe793-7b3f-53f5-bbaa-80bbf1c1fbfe', 3, 4, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'784b43c5-dc09-5b59-b3ec-0a847a9f0891', 0, 5, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd0761396-529b-5cdb-8e04-492e50806512', 1, 5, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f3d759ac-e2f6-57b2-8d11-0a0b04e82f9c', 3, 5, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2137d7f4-f662-54e1-b72a-a20da3208d8f', 0, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd59e466e-d532-5217-a60b-ba726e6f13d7', 1, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'795f858a-6910-5d43-ad8f-069634deb63b', 3, 6, N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1a009a8d-bf61-54f0-960b-f7221a8b0ae1', 0, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6f695df8-e0a9-5e81-8c5c-4467359e57b6', 1, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'00dcfd03-46f2-5d71-84a5-53a01098d311', 2, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e82b3bf6-7529-5560-bba2-820c28798af5', 3, 0, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a0f19dd5-b3b6-517b-bac9-9b74304cb35d', 0, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'72475e7c-c78a-5a53-a755-fd169ccf50b3', 1, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e0f94b80-3de0-5744-8e78-d9e1e55a925b', 2, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'cb930c3a-5859-5e3f-966c-8c33cf56e9fe', 3, 1, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1baa1c4e-5f9e-54bf-a9a4-30c8bb1b6014', 0, 2, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'62b1649c-dc95-5240-9939-8dfc8be8b30d', 1, 2, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7120cd14-cb69-570d-a021-52708fe41362', 2, 2, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'20fac4e8-4598-548f-8cec-f2c4b3c9348c', 3, 2, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1be97b6c-3c0b-5575-9945-11080b0475d7', 0, 3, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'93855697-5fca-5c5c-a857-3ca7e323ef95', 1, 3, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4fb4a1e0-3aae-519e-a8f2-5e9859789c20', 2, 3, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd3372bc2-9fb0-50d5-bf87-6649e0c64ead', 3, 3, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4e7db7b0-bf2d-57dc-a0cb-ce0d80c79abc', 0, 4, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0fc04693-73f7-5e5a-a584-1917f35f37bc', 1, 4, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'301cdd6e-36b5-597f-bca8-928f52f56c8a', 2, 4, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0e06cc4a-681d-536c-aca8-596cee90bf57', 3, 4, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e4c03b40-dcb0-5744-9515-bf0a65a0630f', 0, 5, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f453c66b-0212-54d9-a253-3bd60bd8df44', 1, 5, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'12544a02-ce96-55b2-8f1a-2c5fd3ca439f', 2, 5, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'819e7808-9d01-5ac9-b214-ca47cd9b2a59', 3, 5, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'18d84876-1cd8-5e94-b0cb-2ca41a66ded7', 0, 6, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e11fafe4-a250-5da2-9cb2-8707340e9d6d', 1, 6, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd7435c0f-1720-5262-8067-f7087026adbf', 2, 6, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c7ebee58-6d4d-598b-adc3-3f442633b8bf', 3, 6, N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c727006f-eda4-5a35-8245-48efc7d7af1c', 0, 0, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fe195b36-6c86-5561-865a-64cdebc21767', 1, 0, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'05e21029-cab4-5931-8b4c-836a6485fb48', 2, 0, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b149b779-3d40-51e1-9c2a-c0d87aeda54d', 3, 0, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7069a0b2-9137-5572-b792-8f64acdf321e', 0, 1, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0dcde659-81af-57a4-b4a2-ea9d16f546ad', 1, 1, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ef4bff59-e675-5180-a95e-042c909367c9', 2, 1, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5bd91742-e261-5393-b015-a41eed4e7a24', 3, 1, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0be9c0e8-bf02-5a1d-91ea-b3b65093bade', 0, 2, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bc950a77-97d3-5a2e-8c69-ea6ed47194e1', 1, 2, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0765dfcd-4f1e-5d8d-980e-375f57c45fc0', 2, 2, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e7ae1d17-32fa-5174-85c6-0fdb6eb0a783', 3, 2, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9799f95b-36c4-5272-a01a-54d6804654d3', 0, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'40917019-4abf-5818-89fc-f95103a53fce', 1, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ce2f34fd-b491-5e10-bff0-9eaa66f0f671', 2, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'123a0195-f474-5ce3-9c58-b4b6e4e7d1ac', 3, 3, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fdeccd6f-82bb-5666-8464-7b4fc6ed8b29', 0, 4, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'afb32fb3-fd26-56bc-af8e-239e4904b450', 1, 4, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd579bdc7-41a0-5a44-a889-1cf02cb3e86a', 2, 4, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a80dd084-02f5-5e42-98b0-ba72cd29013b', 3, 4, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8e24448f-0f87-5568-af08-1c2b535a8317', 0, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b2b94922-d3b2-5422-b071-6e7fa47f35d7', 1, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fc3ca3fb-21ed-58b0-aaec-7ec5ccf847ab', 2, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1b5258f5-450f-5fde-be02-dddec7cc88ae', 3, 5, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f927fa48-bc50-5c92-b7a7-64c1201084d7', 0, 6, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0a8772c4-1e16-5c43-9ade-91a735bf324e', 1, 6, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5af2f8c9-312e-5b0b-8229-4836eb28bbd6', 2, 6, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dbf933e4-7301-5c5e-a3af-644441d741f7', 3, 6, N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'87208c05-2e40-5a2f-952e-484e8659a28a', 0, 0, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'02a2f58f-1393-50cf-aad1-c1c00dd56114', 1, 0, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a594767e-da7e-592e-a675-78274f7637c3', 3, 0, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'19ab76ca-f142-5878-835c-08efc17b647b', 0, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7fab74ac-2c27-5ac1-a76d-9ccf80e6e6a6', 1, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd5b2f56c-0846-53e3-ae63-e06cd90916ee', 3, 1, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6ba4f11c-66ce-5673-9a6f-b7be821b7b4c', 0, 2, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2245a8a7-75e2-5005-9a76-2a94c3308432', 1, 2, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'50af50ab-61ad-5a52-832f-a803906264fc', 3, 2, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f704f240-d96a-5b32-a38a-e035d67184df', 0, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b5cccd3c-314f-5b56-8433-548616a9171e', 1, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'aaddf1c5-34d2-5076-9cf9-063d6dafc470', 3, 3, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9c4f5376-08c6-553b-ba5f-bf5654a8d6e6', 0, 4, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'73e78e96-9fe1-5393-906d-6a7a076962f9', 1, 4, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a051f5a2-7f23-5738-a8b3-7ee0f0aa458d', 3, 4, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3abe758c-c679-56c8-bdbd-8d16a1beeca9', 0, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4d441cb0-7905-5226-bf08-57aef0cda2d9', 1, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8d63abe0-a4d6-53bf-b2c9-9aba8507e0be', 3, 5, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1766485e-1ad0-5566-8734-163be067bb87', 0, 6, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3f0fe44e-63f8-5243-a59d-630cae175263', 1, 6, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'da5ddba6-da2a-5cf0-9b24-c190d272d2a9', 3, 6, N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b3cb4d9d-3260-5fc4-8663-5d2ec23eee17', 0, 0, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8da3d2de-2726-59d0-abd7-f9cdb80dd6e0', 1, 0, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'eb45d7b1-b2a4-5876-99c0-7e72df808e8e', 2, 0, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7b80365d-d59c-5438-9793-5e176f1d8f4f', 3, 0, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5f989368-2426-5d61-a67c-d6a7a4a9a4a2', 0, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'55276562-eb79-5ee4-8178-6c3f522d4013', 1, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8b4ce4fd-728d-50ca-8318-e9ace3077ad6', 2, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'604ae1a6-8b2f-51db-9b0c-9a990b3a8a5f', 3, 1, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4723631a-3a28-5d42-b6ee-319cd4888135', 0, 2, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'64274a8e-9482-51a3-88bd-84e856afa768', 1, 2, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'018a19e5-f1d4-53a0-9770-8b0613da2cac', 2, 2, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3a86363d-e5e6-58cf-ac00-39298adbacd7', 3, 2, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6ee02307-ee67-5e01-bb02-3b81f2d7b6ee', 0, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c39206da-db48-542d-a125-39aa8217a60a', 1, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c6a869fb-957a-573f-9098-f60dc12fc7b9', 2, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8a510975-db60-593d-8010-2b3c9e5fbd24', 3, 3, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'09e8522e-c777-5e39-804f-a43ee5d9115f', 0, 4, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'321aba1e-be21-5fe3-a9e0-5d39c2d68f60', 1, 4, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7c497517-90b6-5b4e-94a0-3614b86dc390', 2, 4, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3d41ed4c-a928-5131-a5f6-4c6a616e4116', 3, 4, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'49d2b497-75af-5b11-891f-35bde178f76e', 0, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'eb70267a-6a2f-5eda-9915-ef85a1268dad', 1, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2f8554dc-5324-5711-b5c6-c56d900a5586', 2, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8cee5a7f-f07d-56d2-9f3f-a67e62ab5afd', 3, 5, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'527f4b62-db04-5c9f-8104-8f60a76d4c11', 0, 6, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c75a85b4-86c7-53eb-90f3-0b256ab2001d', 1, 6, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f6f7dc8c-7030-57a5-8105-b0e02de847ec', 2, 6, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dae8993d-e009-5f58-9a57-601aaeeb5d9e', 3, 6, N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'acb67ce7-0e59-5509-aa27-f42dc4c36573', 0, 0, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4c098449-1599-5af8-95ac-97782b11347a', 1, 0, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'99531510-1fa1-5f45-8088-ab969f79747f', 3, 0, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f76c5c23-32c2-51b1-ada6-bd0445a0bf8e', 0, 1, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd73cf1b8-391c-593d-b134-869e8fc8681b', 1, 1, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'548c3cc2-543c-5db4-95cc-e4168c85efb4', 3, 1, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'67bc5863-dc46-535b-9ea2-329286ed4439', 0, 2, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b050ae4b-5450-5f88-9ecf-e6997dba0a37', 1, 2, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ad4c8ac9-f121-52f2-95d0-fee36084d721', 3, 2, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'12904f03-e698-5b2c-8aa0-f4a7dc9a7df6', 0, 3, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'64b9f3da-ac8b-5f55-9527-c05a6ae30504', 1, 3, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ae5250f9-cb2a-5e26-905a-3c688fdb96bf', 3, 3, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b3861342-1f07-5d56-894b-3ef4697a3dc4', 0, 4, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'05ce6041-d3e7-54e6-b28c-7deb5003c8be', 1, 4, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'819b98c2-3dda-5117-ace7-a0286ad3da8f', 3, 4, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6869dcd7-c546-5eea-a9a6-7c537e7189d1', 0, 5, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'16af6479-52bf-5eb5-836d-d09eac46f837', 1, 5, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fbbeb7b3-a30c-54de-83a4-a21bb6cf6817', 3, 5, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd7bc442a-034f-5c3f-b653-b1276b82bfa0', 0, 6, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e9c2e138-038e-5b11-b9ba-5af6e8d56693', 1, 6, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e83eb45b-019d-52af-a1e0-0ec836ad3892', 3, 6, N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'709fcaa5-d7fe-50c6-8ca9-afe26b4a4707', 0, 0, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ff77ee29-c49f-596d-83ab-7736b557b007', 1, 0, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'eb61cec5-da36-5f8b-925b-41125924fa95', 2, 0, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fdeb0346-4830-52ab-b9b5-38abe64452a1', 3, 0, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2cbddb9d-c60a-59c8-8084-1afa77e7226c', 0, 1, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd5326e6e-6c70-570b-8080-8740a22b6e84', 1, 1, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5763633c-ddf8-573c-9719-b2e530ad4e39', 2, 1, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e649a36c-77d0-54fd-ad0d-90aaba4034a2', 3, 1, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'92535e32-8748-5bfa-b808-7b87cbbe2947', 0, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6d1d6559-d418-55b3-b2c8-6662d6e3e5b6', 1, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f6166b78-5060-52e3-a36a-a9e4f7f6d060', 2, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'777c4c62-a111-5319-ae2b-9bf1613dfc7d', 3, 2, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2b2eb852-d421-52f4-8706-8ce40b53d7af', 0, 3, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'12526e95-b856-5df1-afe6-64672846c1e6', 1, 3, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'84c3d477-d553-55ba-8715-c20434b6928a', 2, 3, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f78f8596-d20b-5274-8db7-0373190d76bf', 3, 3, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9282713c-bbb0-5047-b5a1-af44273efc24', 0, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4a2de454-e314-5b56-aac6-ce6960aad0e8', 1, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3b0b2270-8425-5113-b2d1-95afa10e09a0', 2, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'86710ce1-b137-5a68-8d6d-f64deac2660a', 3, 4, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'72515323-80c7-54f2-937e-0f1354d52469', 0, 5, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'56819b57-d52b-5eeb-8988-7f741ba27ea0', 1, 5, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'19805465-8a05-52e7-92a4-56f804ca5ae7', 2, 5, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1857517a-bb89-56e0-99e2-fde1b770423f', 3, 5, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2dbb4ae0-5fd4-5c04-8091-f8e198514a7e', 0, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'de277925-2774-5e9d-a2c3-20d4bf14801a', 1, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4e4ca904-0b67-59db-b0f4-f056422d948a', 2, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8404ce4c-921b-51f4-ac59-bf7647074f07', 3, 6, N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2ff1738f-dcd7-5971-9d64-cca751f8652d', 0, 0, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6fe0b320-f6f6-512e-a9b8-347c21321924', 1, 0, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6f297b3b-92e0-5c3d-b592-5230c5408b4b', 2, 0, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'15fe0abd-42bf-5982-ba9c-50734f681b28', 3, 0, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a3d3c8f7-c530-5827-8add-83dd37114f92', 0, 1, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'97660bb1-f346-58cc-b7c3-8beee9b6dead', 1, 1, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bc67095d-893a-56e6-bdd8-be8df90c8a82', 2, 1, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'253b04a6-6578-51c9-a331-5de645399968', 3, 1, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'97236689-34a8-55d0-8b2f-1ed85f705f70', 0, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'db0205fc-cb42-5b11-8eae-d8decf943bd9', 1, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4de84275-b922-55ca-9882-a62a81c3968b', 2, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7a629654-1c66-5f45-92c8-0125c952cdbc', 3, 2, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1f5aab83-4992-58b4-bd69-a9c2d6c4f885', 0, 3, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b9dd5c63-94de-536a-b820-30db77a57599', 1, 3, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'cae54296-8cf5-5d83-af90-19dcb560b6f8', 2, 3, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f5a68a87-9569-527e-adcc-d6c9915e3f2f', 3, 3, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'904b50e1-f281-56f5-b797-56769d4fd378', 0, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a773409d-571b-596a-8335-2f3d1b0354e3', 1, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c05279a5-5e93-5701-88ef-303bcb23f86e', 2, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'92badc7e-675d-5b24-b6c1-7a5f947452b2', 3, 4, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5bce0d7e-57d6-5cd3-aa11-51ea6e939cf3', 0, 5, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'26d9ebc4-0f8d-56f1-8b59-bb544d157ee1', 1, 5, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ba0b0386-3a92-507e-a5b0-77176dd86bb3', 2, 5, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'64ae5c3f-1c6f-56e4-a813-a24ceb86bb2e', 3, 5, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2e5bc2cf-65da-5fa6-be97-94d8882902ce', 0, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2ac4c828-a196-5c46-aca3-24c0281709bb', 1, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dbfb17ac-a703-5e2e-8998-6a1afc35cffc', 2, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3f3f4150-0f2f-5169-bed3-ff32fa8c5ec7', 3, 6, N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ff65b18c-c700-5fca-8372-8d3eaa70b009', 0, 0, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'11922bc4-fb78-5e3c-b594-ec74894ef0cc', 1, 0, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f91b2f14-7953-5ebe-8591-91f7ef6c400f', 2, 0, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5dd79f3d-c54a-5506-9728-626cd59c0d40', 3, 0, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'331b90ce-3232-5a74-b98f-7b587d808759', 0, 1, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a8947b5d-0484-5220-a8c9-70827f07aac1', 1, 1, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e0bc8ad2-7a0c-5eb7-aa62-a16e58c14dad', 2, 1, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'69979ab1-ae84-50cf-b9af-5076b7e12901', 3, 1, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ed322419-1220-58a0-acc2-e58cb5a688e1', 0, 2, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'fb9ab9f9-b433-570f-992f-3ba7b693e89f', 1, 2, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5fb5f985-5404-51a1-9432-a5a4d65f5f68', 2, 2, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'32d28db6-efe5-5929-8cb5-7430ff7eba26', 3, 2, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'652e236e-15da-58ec-a213-97d33c89df4a', 0, 3, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2cd01d69-3c2e-542d-96ac-ca57b9ba6dd5', 1, 3, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7a8fba14-55cf-501a-ba59-f689352e4de9', 2, 3, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'63587695-e509-54f6-baee-68d2db52a2a8', 3, 3, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a05f0337-42b4-5125-97d3-ab02602f8b38', 0, 4, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b988e70c-a3db-5aef-8e25-565fd9036861', 1, 4, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'98024fed-b5c6-5199-bd62-89f85ee26b79', 2, 4, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3e14282f-e2c2-5703-aa5b-4e069ed18cb2', 3, 4, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'76846a60-13cd-5b1d-be2b-fe754f97ddfd', 0, 5, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4e0c8072-bcaf-584e-9acb-f2e03b07fc84', 1, 5, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3c9ab009-4bc8-55ba-9257-f357f1a81196', 2, 5, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2804e94d-1c15-53d1-af6c-6a0123123d2f', 3, 5, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3d3efe36-8291-5d7c-af1d-3a045f374cfc', 0, 6, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'67e017e4-8888-5b2c-aaef-02887bd52835', 1, 6, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'4ec9ef3e-6644-58fc-9518-be1017a3aa37', 2, 6, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'3e77876d-6d24-5b0b-b169-1ebb8d4e1019', 3, 6, N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0be86cee-a4b2-59cd-a722-08234bb5a11e', 0, 0, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'de179523-a174-5a59-8f42-ee2d2cdd2611', 1, 0, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'47f2d640-1c42-54c0-8d73-fc317ddfb97a', 2, 0, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'54ab7334-1d11-5f9a-a760-d71a2e41ed8f', 3, 0, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'08ececcf-1cd3-5954-bcc8-4c78bed228b3', 0, 1, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'78702a62-34cf-5a6f-8497-14a6b16282cc', 1, 1, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bd5581c9-b97a-56c8-ab5d-d484792a6ab9', 2, 1, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9bce92a2-d713-5c89-a64c-e08e136dc43a', 3, 1, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2d6d33a0-7d73-56c7-9c80-84c16b1597d9', 0, 2, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6c86fb25-1253-5715-8eb7-ddd68a9143be', 1, 2, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'eac14f22-4350-5620-9bb9-7be78b735d55', 2, 2, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b03e31e9-26f3-5eae-9cdb-a66429a258d4', 3, 2, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a5606101-d68b-556f-8ea6-9217df3ec0fd', 0, 3, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'1461a534-e3ba-551e-b677-3e05531009a4', 1, 3, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e80f80dd-db83-533f-9633-e2ff2a5bada5', 2, 3, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9333fe95-fb09-590c-9fb8-907e77acb89a', 3, 3, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'17ba3495-df0a-51f6-8056-58ff2476fa0d', 0, 4, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'168b4d39-7c01-505c-872a-7acf8c5a9805', 1, 4, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'c0469b72-61fe-59db-9e7a-52760201da6b', 2, 4, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ed3ab6dc-48c5-5a88-b63b-283efb3dcb0b', 3, 4, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a7c429ee-a515-5fbe-aab1-6d730b3c4e4a', 0, 5, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5d737307-55d6-520a-8094-f7978bc98a85', 1, 5, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'40b0cd40-9d9d-5584-95dc-926b79a7096a', 2, 5, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'859b4d46-fb89-583c-8ad7-f5f39940dc1e', 3, 5, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'20439ebf-eacb-59a0-bb85-b05d91631f23', 0, 6, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd49fdb3c-7dfe-50f4-b81e-19fd2c1a068d', 1, 6, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7ddbe312-7cdb-5129-b076-305918ef42d4', 2, 6, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0605c6ed-ddc7-57af-8900-0f137b5aac20', 3, 6, N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'ce2642bd-170e-5a4b-9001-cc49e79273c8', 0, 0, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'deb81ea1-0e68-5193-8eea-488b02edb92a', 1, 0, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e5cb6067-b6c8-5f65-b31e-dde7b92a50a6', 3, 0, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f0581c45-8b34-5326-b60a-05abe25aeb2f', 0, 1, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'12c7d189-a731-5c82-a067-e2fd16c93870', 1, 1, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'0e41bf6f-2cf7-514e-b4de-b7163157ffb2', 3, 1, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5bc35d6b-b715-5a45-a9ee-f2eaa6d6e677', 0, 2, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4', 1, 2, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6b6306b1-b204-5cb5-946e-b72d09e9d6fe', 3, 2, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a576cbfa-baa1-5936-afb0-69a52676a327', 0, 3, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9aa4fd81-05df-5ce8-8912-5b7bf45af3b0', 1, 3, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'db4cf3fd-af36-560e-b954-aa9d4778afad', 3, 3, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'05481f44-5882-527f-9761-0cf986322958', 0, 4, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7d432576-77ba-56b0-ad56-a6315a45a144', 1, 4, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'20a134a9-ccae-5b7e-9c4d-ef1a5da1bd24', 3, 4, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2d2d5510-4830-5464-ac61-5c4fd365db5b', 0, 5, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'851b7816-6ad8-5f6c-931c-1f59400273b4', 1, 5, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'abf2682c-1586-5c51-b0dc-42b9b2b23f08', 3, 5, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'50b8f458-4e38-5b2d-922d-23e8bd34e1e8', 0, 6, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'939893a6-b8d5-534b-b99d-8ff27ffdb5ce', 1, 6, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8cfd93e0-1426-5fa8-af22-9b02f4ef2ec3', 3, 6, N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'8e83c2c3-3a0b-5d7c-822c-c49c9dd8df2b', 0, 0, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'580a7ab3-4fb6-574f-a2da-b41cfa9cdabc', 1, 0, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'f07ccf86-9d48-5e2a-a1f6-23ca369349d3', 2, 0, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'09680855-922f-5770-8ebc-aa4214ac2db7', 3, 0, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a08beb45-3626-5344-bd0a-0bfe5685ae35', 0, 1, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'09a6cc89-1bdc-54d8-8524-15cc329348b3', 1, 1, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'2bd74a84-e865-5316-83e9-452434215177', 2, 1, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'551cf3cc-de03-5a6d-98bf-8cc3c0d04e8f', 3, 1, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'7e2792fb-0db0-5f38-b623-9fd1c6b3ff25', 0, 2, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a759a0d8-5ba3-5e88-842c-a17c2441230e', 1, 2, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5eb174b6-961e-5b02-8cd9-1a27b2f81f2b', 2, 2, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'6a1b2754-9f88-5fa1-8c27-23110488a533', 3, 2, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'11317bb7-4dc3-54aa-8597-bbf43cd2fa8d', 0, 3, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dc4e53c4-8d20-5f39-8dd1-5c64846f595b', 1, 3, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'dcfab264-2e64-5d08-bfdf-af3b9c9a7f33', 2, 3, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'b2421a56-7174-5588-bc98-5109a814cd7a', 3, 3, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd13c9f07-213e-56d4-a7aa-d09a2ea922f7', 0, 4, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'bf99062e-6bd9-5a59-92a2-340fa815d0ed', 1, 4, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5822db34-bbe6-5e86-be0a-6071c6f0c19b', 2, 4, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a42f081b-c539-5e15-a1f9-429ae189f766', 3, 4, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a1932df5-1730-5969-a618-6501e9867c21', 0, 5, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'a83cf259-24f6-54bb-b643-e313b64e6bb8', 1, 5, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'd8383b5a-2db0-5c47-b248-cc0e8cea552a', 2, 5, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'590b226f-96c0-5b4a-9a2a-a5f101c34de7', 3, 5, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'476483e2-861c-5cd1-99c8-11f021aabe1a', 0, 6, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'e2b74918-568a-576a-be32-82bbc4ce13e6', 1, 6, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'9705ef9a-f911-5556-bcee-cf8d5975909e', 2, 6, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[Meals] ([MealID], [MealType], [DayOfWeek], [MealPlanID]) VALUES (N'5f719dd1-a439-577d-8ccd-de43b2a93222', 3, 6, N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO

-- ============================================================
-- Servings
-- ============================================================
SET IDENTITY_INSERT [dbo].[Servings] ON
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'f59bd2f8-5db0-5f5e-ba72-524326340c7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (2, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'f59bd2f8-5db0-5f5e-ba72-524326340c7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (3, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'f59bd2f8-5db0-5f5e-ba72-524326340c7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (4, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'c7ea3438-2dd9-561c-ae64-b33777cbe4b9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (5, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'c7ea3438-2dd9-561c-ae64-b33777cbe4b9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (6, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'c7ea3438-2dd9-561c-ae64-b33777cbe4b9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (7, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'd2d321c2-d880-5ae5-bea7-269b49c4a66e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (8, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'd2d321c2-d880-5ae5-bea7-269b49c4a66e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (9, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'd2d321c2-d880-5ae5-bea7-269b49c4a66e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (10, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'f00c7c74-f02d-5393-9c64-d257b176e355')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (11, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'f00c7c74-f02d-5393-9c64-d257b176e355')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (12, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'f00c7c74-f02d-5393-9c64-d257b176e355')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (13, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'b434323d-0da5-531b-9eb6-31658a597fb6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (14, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'b434323d-0da5-531b-9eb6-31658a597fb6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (15, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'b434323d-0da5-531b-9eb6-31658a597fb6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (16, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'b434323d-0da5-531b-9eb6-31658a597fb6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (17, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'0532ab92-7b81-5efb-9ea3-2c49e6abda0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (18, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'0532ab92-7b81-5efb-9ea3-2c49e6abda0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (19, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'0532ab92-7b81-5efb-9ea3-2c49e6abda0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (20, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'c8035762-07d0-5997-8a2f-ac5c6714ad5a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (21, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'c8035762-07d0-5997-8a2f-ac5c6714ad5a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (22, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'c8035762-07d0-5997-8a2f-ac5c6714ad5a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (23, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'58cf8c31-8b71-5a2d-a6e5-a87bc514947b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (24, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'58cf8c31-8b71-5a2d-a6e5-a87bc514947b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (25, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'58cf8c31-8b71-5a2d-a6e5-a87bc514947b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (26, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'8d85069e-459f-5b68-be90-786d533a43d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (27, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'8d85069e-459f-5b68-be90-786d533a43d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (28, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'8d85069e-459f-5b68-be90-786d533a43d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (29, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'53995376-3f6f-5744-a205-2a028c95caa2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (30, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'53995376-3f6f-5744-a205-2a028c95caa2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (31, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'53995376-3f6f-5744-a205-2a028c95caa2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (32, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'42b0c056-ec71-58e9-95ff-f620920974d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (33, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'42b0c056-ec71-58e9-95ff-f620920974d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (34, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'42b0c056-ec71-58e9-95ff-f620920974d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (35, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'0b8c6f53-4895-5ff6-84b3-374444f29708')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (36, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'0b8c6f53-4895-5ff6-84b3-374444f29708')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (37, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'0b8c6f53-4895-5ff6-84b3-374444f29708')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (38, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'0b8c6f53-4895-5ff6-84b3-374444f29708')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (39, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'ffd750bf-54c0-50c2-a0bb-f9249fc24f4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (40, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'ffd750bf-54c0-50c2-a0bb-f9249fc24f4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (41, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'ffd750bf-54c0-50c2-a0bb-f9249fc24f4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (42, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'66ea7dc1-bc27-50f3-954a-4c16db8171ba')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (43, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'66ea7dc1-bc27-50f3-954a-4c16db8171ba')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (44, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'66ea7dc1-bc27-50f3-954a-4c16db8171ba')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (45, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'95882cfc-3557-5c41-b8f5-07440be0bf37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (46, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'95882cfc-3557-5c41-b8f5-07440be0bf37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (47, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'95882cfc-3557-5c41-b8f5-07440be0bf37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (48, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'51ec1292-b705-5ce2-95e4-dd2baacc8b36')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (49, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'51ec1292-b705-5ce2-95e4-dd2baacc8b36')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (50, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'5d60ca67-a51f-5ca9-8766-2b810e743d6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (51, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'5d60ca67-a51f-5ca9-8766-2b810e743d6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (52, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'5d60ca67-a51f-5ca9-8766-2b810e743d6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (53, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'5d60ca67-a51f-5ca9-8766-2b810e743d6e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (54, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'9578487c-c10a-5cc5-913d-3dab62ace836')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (55, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'9578487c-c10a-5cc5-913d-3dab62ace836')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (56, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'9578487c-c10a-5cc5-913d-3dab62ace836')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (57, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'8d7f90ae-5434-5445-8446-29705c0a175a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (58, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'8d7f90ae-5434-5445-8446-29705c0a175a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (59, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'8d7f90ae-5434-5445-8446-29705c0a175a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (60, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'8d7f90ae-5434-5445-8446-29705c0a175a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (61, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'cc475532-e362-591f-9b35-40e6db370abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (62, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'cc475532-e362-591f-9b35-40e6db370abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (63, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'cc475532-e362-591f-9b35-40e6db370abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (64, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'c124b643-7f1f-59e3-b854-e8e86a70f14d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (65, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'c124b643-7f1f-59e3-b854-e8e86a70f14d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (66, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'c124b643-7f1f-59e3-b854-e8e86a70f14d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (67, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'c124b643-7f1f-59e3-b854-e8e86a70f14d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (68, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'aa2f581b-9f6c-5075-9840-ace0dfbc9549')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (69, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'aa2f581b-9f6c-5075-9840-ace0dfbc9549')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (70, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'aa2f581b-9f6c-5075-9840-ace0dfbc9549')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (71, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'788fb9da-3dd2-5386-b18d-9776723c49dd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (72, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'788fb9da-3dd2-5386-b18d-9776723c49dd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (73, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'788fb9da-3dd2-5386-b18d-9776723c49dd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (74, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'788fb9da-3dd2-5386-b18d-9776723c49dd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (75, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'e925c951-369b-5157-8615-aa9160be269b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (76, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'e925c951-369b-5157-8615-aa9160be269b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (77, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'def78937-25ea-5b4f-963d-9fb260477666')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (78, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'def78937-25ea-5b4f-963d-9fb260477666')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (79, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'def78937-25ea-5b4f-963d-9fb260477666')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (80, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'4e5a6c94-8d0a-597c-ba66-8dbdaa25a84b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (81, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'4e5a6c94-8d0a-597c-ba66-8dbdaa25a84b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (82, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'4e5a6c94-8d0a-597c-ba66-8dbdaa25a84b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (83, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'a76c6bb2-bf48-5ce6-8ac4-8ae532f96cbd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (84, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'a76c6bb2-bf48-5ce6-8ac4-8ae532f96cbd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (85, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'a76c6bb2-bf48-5ce6-8ac4-8ae532f96cbd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (86, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'a76c6bb2-bf48-5ce6-8ac4-8ae532f96cbd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (87, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'5c219680-b4bb-5b99-8d18-2722126f2a7e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (88, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'5c219680-b4bb-5b99-8d18-2722126f2a7e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (89, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'd6ecff82-3952-58e4-a157-3878d940d908')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (90, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'd6ecff82-3952-58e4-a157-3878d940d908')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (91, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'd6ecff82-3952-58e4-a157-3878d940d908')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (92, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'd6ecff82-3952-58e4-a157-3878d940d908')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (93, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'1ce53467-c95a-5708-8220-2373ebe28817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (94, N'e6391c3a-daeb-42f8-9f32-a3f93a81a0e2', 1, N'1ce53467-c95a-5708-8220-2373ebe28817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (95, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'1ce53467-c95a-5708-8220-2373ebe28817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (96, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'd42ccd85-23de-5fe3-bc08-38ed5baef91e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (97, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'd42ccd85-23de-5fe3-bc08-38ed5baef91e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (98, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'd42ccd85-23de-5fe3-bc08-38ed5baef91e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (99, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'5b035714-7dd6-58d7-af7e-d023f383bd22')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (100, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'5b035714-7dd6-58d7-af7e-d023f383bd22')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (101, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'17e21b24-37d8-5b1c-ab9d-1702650bc0e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (102, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'17e21b24-37d8-5b1c-ab9d-1702650bc0e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (103, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'17e21b24-37d8-5b1c-ab9d-1702650bc0e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (104, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'e89dfae6-e4ce-560f-8782-57dff1a355fb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (105, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'e89dfae6-e4ce-560f-8782-57dff1a355fb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (106, N'b0f2783f-787e-4ca7-b382-1ab0bf4f1661', 1, N'e89dfae6-e4ce-560f-8782-57dff1a355fb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (107, N'a419ef64-81f5-4a8f-9686-a645def973c8', 2, N'ec05673e-3b2e-56e6-9a7d-ff547b56a1f2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (108, N'ca56c07e-b903-4c0c-8e42-464ab473978f', 1, N'ec05673e-3b2e-56e6-9a7d-ff547b56a1f2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (109, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'ec05673e-3b2e-56e6-9a7d-ff547b56a1f2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (110, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'ec05673e-3b2e-56e6-9a7d-ff547b56a1f2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (111, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'fec2e134-9cbc-59f1-92fb-6c8f7944e1e5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (112, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'fec2e134-9cbc-59f1-92fb-6c8f7944e1e5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (113, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'53cacec8-7cc2-5c2f-a718-88af49ccd27c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (114, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'53cacec8-7cc2-5c2f-a718-88af49ccd27c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (115, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'53cacec8-7cc2-5c2f-a718-88af49ccd27c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (116, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'53cacec8-7cc2-5c2f-a718-88af49ccd27c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (117, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'53f394af-3dd7-5bd1-b101-6fe30752de80')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (118, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'53f394af-3dd7-5bd1-b101-6fe30752de80')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (119, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'53f394af-3dd7-5bd1-b101-6fe30752de80')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (120, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'53f394af-3dd7-5bd1-b101-6fe30752de80')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (121, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'f91e84c3-2ccd-522d-a946-af7da7aa122b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (122, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'f91e84c3-2ccd-522d-a946-af7da7aa122b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (123, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'f91e84c3-2ccd-522d-a946-af7da7aa122b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (124, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'529bd54f-5991-5fc0-a7f0-4556f08a8042')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (125, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'529bd54f-5991-5fc0-a7f0-4556f08a8042')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (126, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'01bc8e68-021c-53d5-9d4a-b76b77efc53a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (127, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'01bc8e68-021c-53d5-9d4a-b76b77efc53a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (128, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'01bc8e68-021c-53d5-9d4a-b76b77efc53a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (129, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'efe1af9f-a574-5401-a664-c82c1dcc900f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (130, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'efe1af9f-a574-5401-a664-c82c1dcc900f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (131, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'efe1af9f-a574-5401-a664-c82c1dcc900f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (132, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'efe1af9f-a574-5401-a664-c82c1dcc900f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (133, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'243d04b5-c930-56a2-9ad7-fcabd69ac3d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (134, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'243d04b5-c930-56a2-9ad7-fcabd69ac3d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (135, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'243d04b5-c930-56a2-9ad7-fcabd69ac3d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (136, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'dc446886-a8fe-5bad-a471-f01bca1ab331')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (137, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'dc446886-a8fe-5bad-a471-f01bca1ab331')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (138, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'f32bbda2-6e85-5bbb-ab62-88c929551dce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (139, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'f32bbda2-6e85-5bbb-ab62-88c929551dce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (140, N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', 1, N'f32bbda2-6e85-5bbb-ab62-88c929551dce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (141, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'f32bbda2-6e85-5bbb-ab62-88c929551dce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (142, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'15a42d67-e2c2-5ac3-90df-1873fa0f5436')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (143, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'15a42d67-e2c2-5ac3-90df-1873fa0f5436')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (144, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'15a42d67-e2c2-5ac3-90df-1873fa0f5436')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (145, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'15a42d67-e2c2-5ac3-90df-1873fa0f5436')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (146, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'821693b3-15c5-5d54-9147-6e123d2a064c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (147, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'821693b3-15c5-5d54-9147-6e123d2a064c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (148, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'821693b3-15c5-5d54-9147-6e123d2a064c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (149, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'864d65e2-f173-5180-9af6-580e8c69d0d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (150, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'864d65e2-f173-5180-9af6-580e8c69d0d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (151, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'dc22d328-3b76-54d0-b469-9dded91ed89d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (152, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'dc22d328-3b76-54d0-b469-9dded91ed89d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (153, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'dc22d328-3b76-54d0-b469-9dded91ed89d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (154, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'4a22e643-14a7-5bdd-b105-a42cde786c32')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (155, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'4a22e643-14a7-5bdd-b105-a42cde786c32')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (156, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'4a22e643-14a7-5bdd-b105-a42cde786c32')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (157, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'cc8c4bbf-1b7c-50f4-b608-d6ff97cdfa33')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (158, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'cc8c4bbf-1b7c-50f4-b608-d6ff97cdfa33')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (159, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'cc8c4bbf-1b7c-50f4-b608-d6ff97cdfa33')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (160, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'3db90f4a-b0aa-5a2b-946b-8c4b9a37a584')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (161, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'3db90f4a-b0aa-5a2b-946b-8c4b9a37a584')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (162, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'3db90f4a-b0aa-5a2b-946b-8c4b9a37a584')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (163, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'1ed9f7f4-7d60-596a-a80b-e1d2698e843b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (164, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'1ed9f7f4-7d60-596a-a80b-e1d2698e843b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (165, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'1ed9f7f4-7d60-596a-a80b-e1d2698e843b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (166, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'36c26995-f4bf-503e-9c36-365eba2798bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (167, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'36c26995-f4bf-503e-9c36-365eba2798bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (168, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'36c26995-f4bf-503e-9c36-365eba2798bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (169, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'5c6600b2-eaa9-51b0-bb94-ffc7f5cdd3af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (170, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'5c6600b2-eaa9-51b0-bb94-ffc7f5cdd3af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (171, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'5c6600b2-eaa9-51b0-bb94-ffc7f5cdd3af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (172, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'5c6600b2-eaa9-51b0-bb94-ffc7f5cdd3af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (173, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'afef6643-ade3-55cf-a672-c47c92e5b4ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (174, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'afef6643-ade3-55cf-a672-c47c92e5b4ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (175, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'afef6643-ade3-55cf-a672-c47c92e5b4ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (176, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'b699c0a3-ff75-5d52-b3a9-ff60329d42f4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (177, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'b699c0a3-ff75-5d52-b3a9-ff60329d42f4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (178, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'b699c0a3-ff75-5d52-b3a9-ff60329d42f4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (179, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'00fa1a8e-9e51-5015-8333-ed86d97e3872')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (180, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'00fa1a8e-9e51-5015-8333-ed86d97e3872')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (181, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'00fa1a8e-9e51-5015-8333-ed86d97e3872')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (182, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'fce04bee-f089-5653-a943-5649a7c3200e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (183, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'fce04bee-f089-5653-a943-5649a7c3200e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (184, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'd0a082c4-ea21-510c-8c32-0f9cd687feda')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (185, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'd0a082c4-ea21-510c-8c32-0f9cd687feda')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (186, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'd0a082c4-ea21-510c-8c32-0f9cd687feda')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (187, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'd0a082c4-ea21-510c-8c32-0f9cd687feda')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (188, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'13b8a7fb-7e20-595b-98c8-e2d74abafac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (189, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'13b8a7fb-7e20-595b-98c8-e2d74abafac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (190, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'13b8a7fb-7e20-595b-98c8-e2d74abafac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (191, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'8ad5b97d-738c-55f1-b352-63bb27f32664')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (192, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'8ad5b97d-738c-55f1-b352-63bb27f32664')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (193, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'8ad5b97d-738c-55f1-b352-63bb27f32664')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (194, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'8ad5b97d-738c-55f1-b352-63bb27f32664')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (195, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'513fc195-3796-516b-acd9-a6c0c9c54450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (196, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'513fc195-3796-516b-acd9-a6c0c9c54450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (197, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'513fc195-3796-516b-acd9-a6c0c9c54450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (198, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'7dffe793-7b3f-53f5-bbaa-80bbf1c1fbfe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (199, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'7dffe793-7b3f-53f5-bbaa-80bbf1c1fbfe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (200, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'7dffe793-7b3f-53f5-bbaa-80bbf1c1fbfe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (201, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'7dffe793-7b3f-53f5-bbaa-80bbf1c1fbfe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (202, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'784b43c5-dc09-5b59-b3ec-0a847a9f0891')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (203, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'784b43c5-dc09-5b59-b3ec-0a847a9f0891')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (204, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'784b43c5-dc09-5b59-b3ec-0a847a9f0891')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (205, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'd0761396-529b-5cdb-8e04-492e50806512')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (206, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'd0761396-529b-5cdb-8e04-492e50806512')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (207, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'd0761396-529b-5cdb-8e04-492e50806512')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (208, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'f3d759ac-e2f6-57b2-8d11-0a0b04e82f9c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (209, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'f3d759ac-e2f6-57b2-8d11-0a0b04e82f9c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (210, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'f3d759ac-e2f6-57b2-8d11-0a0b04e82f9c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (211, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'2137d7f4-f662-54e1-b72a-a20da3208d8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (212, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'2137d7f4-f662-54e1-b72a-a20da3208d8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (213, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'2137d7f4-f662-54e1-b72a-a20da3208d8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (214, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'd59e466e-d532-5217-a60b-ba726e6f13d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (215, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'd59e466e-d532-5217-a60b-ba726e6f13d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (216, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'd59e466e-d532-5217-a60b-ba726e6f13d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (217, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'd59e466e-d532-5217-a60b-ba726e6f13d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (218, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'795f858a-6910-5d43-ad8f-069634deb63b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (219, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'795f858a-6910-5d43-ad8f-069634deb63b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (220, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'795f858a-6910-5d43-ad8f-069634deb63b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (221, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'1a009a8d-bf61-54f0-960b-f7221a8b0ae1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (222, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'1a009a8d-bf61-54f0-960b-f7221a8b0ae1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (223, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'1a009a8d-bf61-54f0-960b-f7221a8b0ae1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (224, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'6f695df8-e0a9-5e81-8c5c-4467359e57b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (225, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'6f695df8-e0a9-5e81-8c5c-4467359e57b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (226, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'6f695df8-e0a9-5e81-8c5c-4467359e57b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (227, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'00dcfd03-46f2-5d71-84a5-53a01098d311')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (228, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'00dcfd03-46f2-5d71-84a5-53a01098d311')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (229, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'e82b3bf6-7529-5560-bba2-820c28798af5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (230, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'e82b3bf6-7529-5560-bba2-820c28798af5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (231, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'e82b3bf6-7529-5560-bba2-820c28798af5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (232, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'e82b3bf6-7529-5560-bba2-820c28798af5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (233, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'a0f19dd5-b3b6-517b-bac9-9b74304cb35d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (234, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'a0f19dd5-b3b6-517b-bac9-9b74304cb35d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (235, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'a0f19dd5-b3b6-517b-bac9-9b74304cb35d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (236, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'72475e7c-c78a-5a53-a755-fd169ccf50b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (237, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'72475e7c-c78a-5a53-a755-fd169ccf50b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (238, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'72475e7c-c78a-5a53-a755-fd169ccf50b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (239, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'e0f94b80-3de0-5744-8e78-d9e1e55a925b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (240, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'e0f94b80-3de0-5744-8e78-d9e1e55a925b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (241, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'cb930c3a-5859-5e3f-966c-8c33cf56e9fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (242, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'cb930c3a-5859-5e3f-966c-8c33cf56e9fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (243, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'cb930c3a-5859-5e3f-966c-8c33cf56e9fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (244, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'1baa1c4e-5f9e-54bf-a9a4-30c8bb1b6014')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (245, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'1baa1c4e-5f9e-54bf-a9a4-30c8bb1b6014')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (246, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'62b1649c-dc95-5240-9939-8dfc8be8b30d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (247, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'62b1649c-dc95-5240-9939-8dfc8be8b30d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (248, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'62b1649c-dc95-5240-9939-8dfc8be8b30d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (249, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'62b1649c-dc95-5240-9939-8dfc8be8b30d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (250, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'7120cd14-cb69-570d-a021-52708fe41362')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (251, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'7120cd14-cb69-570d-a021-52708fe41362')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (252, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'20fac4e8-4598-548f-8cec-f2c4b3c9348c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (253, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'20fac4e8-4598-548f-8cec-f2c4b3c9348c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (254, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'20fac4e8-4598-548f-8cec-f2c4b3c9348c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (255, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'1be97b6c-3c0b-5575-9945-11080b0475d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (256, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'1be97b6c-3c0b-5575-9945-11080b0475d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (257, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'1be97b6c-3c0b-5575-9945-11080b0475d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (258, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'1be97b6c-3c0b-5575-9945-11080b0475d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (259, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'93855697-5fca-5c5c-a857-3ca7e323ef95')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (260, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'93855697-5fca-5c5c-a857-3ca7e323ef95')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (261, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'93855697-5fca-5c5c-a857-3ca7e323ef95')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (262, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'4fb4a1e0-3aae-519e-a8f2-5e9859789c20')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (263, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'4fb4a1e0-3aae-519e-a8f2-5e9859789c20')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (264, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'd3372bc2-9fb0-50d5-bf87-6649e0c64ead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (265, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'd3372bc2-9fb0-50d5-bf87-6649e0c64ead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (266, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'd3372bc2-9fb0-50d5-bf87-6649e0c64ead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (267, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'd3372bc2-9fb0-50d5-bf87-6649e0c64ead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (268, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'4e7db7b0-bf2d-57dc-a0cb-ce0d80c79abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (269, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'4e7db7b0-bf2d-57dc-a0cb-ce0d80c79abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (270, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'4e7db7b0-bf2d-57dc-a0cb-ce0d80c79abc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (271, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'0fc04693-73f7-5e5a-a584-1917f35f37bc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (272, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'0fc04693-73f7-5e5a-a584-1917f35f37bc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (273, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'0fc04693-73f7-5e5a-a584-1917f35f37bc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (274, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'301cdd6e-36b5-597f-bca8-928f52f56c8a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (275, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'301cdd6e-36b5-597f-bca8-928f52f56c8a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (276, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'0e06cc4a-681d-536c-aca8-596cee90bf57')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (277, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'0e06cc4a-681d-536c-aca8-596cee90bf57')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (278, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'0e06cc4a-681d-536c-aca8-596cee90bf57')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (279, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'e4c03b40-dcb0-5744-9515-bf0a65a0630f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (280, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'e4c03b40-dcb0-5744-9515-bf0a65a0630f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (281, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'e4c03b40-dcb0-5744-9515-bf0a65a0630f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (282, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'f453c66b-0212-54d9-a253-3bd60bd8df44')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (283, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'f453c66b-0212-54d9-a253-3bd60bd8df44')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (284, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'f453c66b-0212-54d9-a253-3bd60bd8df44')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (285, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'f453c66b-0212-54d9-a253-3bd60bd8df44')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (286, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'12544a02-ce96-55b2-8f1a-2c5fd3ca439f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (287, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'12544a02-ce96-55b2-8f1a-2c5fd3ca439f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (288, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'819e7808-9d01-5ac9-b214-ca47cd9b2a59')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (289, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'819e7808-9d01-5ac9-b214-ca47cd9b2a59')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (290, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'819e7808-9d01-5ac9-b214-ca47cd9b2a59')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (291, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'18d84876-1cd8-5e94-b0cb-2ca41a66ded7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (292, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'18d84876-1cd8-5e94-b0cb-2ca41a66ded7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (293, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'18d84876-1cd8-5e94-b0cb-2ca41a66ded7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (294, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'e11fafe4-a250-5da2-9cb2-8707340e9d6d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (295, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'e11fafe4-a250-5da2-9cb2-8707340e9d6d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (296, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'e11fafe4-a250-5da2-9cb2-8707340e9d6d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (297, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'd7435c0f-1720-5262-8067-f7087026adbf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (298, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'd7435c0f-1720-5262-8067-f7087026adbf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (299, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'c7ebee58-6d4d-598b-adc3-3f442633b8bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (300, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'c7ebee58-6d4d-598b-adc3-3f442633b8bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (301, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'c7ebee58-6d4d-598b-adc3-3f442633b8bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (302, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'c727006f-eda4-5a35-8245-48efc7d7af1c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (303, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'c727006f-eda4-5a35-8245-48efc7d7af1c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (304, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'c727006f-eda4-5a35-8245-48efc7d7af1c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (305, N'7f23017d-8d14-453f-9c52-391f47cda810', 2, N'fe195b36-6c86-5561-865a-64cdebc21767')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (306, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'fe195b36-6c86-5561-865a-64cdebc21767')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (307, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'fe195b36-6c86-5561-865a-64cdebc21767')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (308, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'05e21029-cab4-5931-8b4c-836a6485fb48')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (309, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'05e21029-cab4-5931-8b4c-836a6485fb48')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (310, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'b149b779-3d40-51e1-9c2a-c0d87aeda54d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (311, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'b149b779-3d40-51e1-9c2a-c0d87aeda54d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (312, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'b149b779-3d40-51e1-9c2a-c0d87aeda54d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (313, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'7069a0b2-9137-5572-b792-8f64acdf321e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (314, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'7069a0b2-9137-5572-b792-8f64acdf321e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (315, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'7069a0b2-9137-5572-b792-8f64acdf321e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (316, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'0dcde659-81af-57a4-b4a2-ea9d16f546ad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (317, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 2, N'0dcde659-81af-57a4-b4a2-ea9d16f546ad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (318, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'0dcde659-81af-57a4-b4a2-ea9d16f546ad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (319, N'344eb7bb-ca54-41ec-b768-2feb87593494', 1, N'ef4bff59-e675-5180-a95e-042c909367c9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (320, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'ef4bff59-e675-5180-a95e-042c909367c9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (321, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'5bd91742-e261-5393-b015-a41eed4e7a24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (322, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'5bd91742-e261-5393-b015-a41eed4e7a24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (323, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'5bd91742-e261-5393-b015-a41eed4e7a24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (324, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'0be9c0e8-bf02-5a1d-91ea-b3b65093bade')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (325, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'0be9c0e8-bf02-5a1d-91ea-b3b65093bade')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (326, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'0be9c0e8-bf02-5a1d-91ea-b3b65093bade')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (327, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'bc950a77-97d3-5a2e-8c69-ea6ed47194e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (328, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'bc950a77-97d3-5a2e-8c69-ea6ed47194e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (329, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'bc950a77-97d3-5a2e-8c69-ea6ed47194e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (330, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'0765dfcd-4f1e-5d8d-980e-375f57c45fc0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (331, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'e7ae1d17-32fa-5174-85c6-0fdb6eb0a783')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (332, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'e7ae1d17-32fa-5174-85c6-0fdb6eb0a783')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (333, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'e7ae1d17-32fa-5174-85c6-0fdb6eb0a783')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (334, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'9799f95b-36c4-5272-a01a-54d6804654d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (335, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'9799f95b-36c4-5272-a01a-54d6804654d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (336, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'9799f95b-36c4-5272-a01a-54d6804654d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (337, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'40917019-4abf-5818-89fc-f95103a53fce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (338, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'40917019-4abf-5818-89fc-f95103a53fce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (339, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'40917019-4abf-5818-89fc-f95103a53fce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (340, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'ce2f34fd-b491-5e10-bff0-9eaa66f0f671')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (341, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'ce2f34fd-b491-5e10-bff0-9eaa66f0f671')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (342, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'123a0195-f474-5ce3-9c58-b4b6e4e7d1ac')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (343, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'123a0195-f474-5ce3-9c58-b4b6e4e7d1ac')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (344, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'123a0195-f474-5ce3-9c58-b4b6e4e7d1ac')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (345, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 3, N'fdeccd6f-82bb-5666-8464-7b4fc6ed8b29')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (346, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'fdeccd6f-82bb-5666-8464-7b4fc6ed8b29')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (347, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'fdeccd6f-82bb-5666-8464-7b4fc6ed8b29')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (348, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 6, N'afb32fb3-fd26-56bc-af8e-239e4904b450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (349, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'afb32fb3-fd26-56bc-af8e-239e4904b450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (350, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'afb32fb3-fd26-56bc-af8e-239e4904b450')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (351, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'd579bdc7-41a0-5a44-a889-1cf02cb3e86a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (352, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'd579bdc7-41a0-5a44-a889-1cf02cb3e86a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (353, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'a80dd084-02f5-5e42-98b0-ba72cd29013b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (354, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'a80dd084-02f5-5e42-98b0-ba72cd29013b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (355, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'a80dd084-02f5-5e42-98b0-ba72cd29013b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (356, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'8e24448f-0f87-5568-af08-1c2b535a8317')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (357, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'8e24448f-0f87-5568-af08-1c2b535a8317')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (358, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'8e24448f-0f87-5568-af08-1c2b535a8317')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (359, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'b2b94922-d3b2-5422-b071-6e7fa47f35d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (360, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'b2b94922-d3b2-5422-b071-6e7fa47f35d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (361, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'b2b94922-d3b2-5422-b071-6e7fa47f35d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (362, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'fc3ca3fb-21ed-58b0-aaec-7ec5ccf847ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (363, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'fc3ca3fb-21ed-58b0-aaec-7ec5ccf847ab')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (364, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 2, N'1b5258f5-450f-5fde-be02-dddec7cc88ae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (365, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'1b5258f5-450f-5fde-be02-dddec7cc88ae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (366, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'1b5258f5-450f-5fde-be02-dddec7cc88ae')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (367, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'f927fa48-bc50-5c92-b7a7-64c1201084d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (368, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'f927fa48-bc50-5c92-b7a7-64c1201084d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (369, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'f927fa48-bc50-5c92-b7a7-64c1201084d7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (370, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'0a8772c4-1e16-5c43-9ade-91a735bf324e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (371, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'0a8772c4-1e16-5c43-9ade-91a735bf324e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (372, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'0a8772c4-1e16-5c43-9ade-91a735bf324e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (373, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'5af2f8c9-312e-5b0b-8229-4836eb28bbd6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (374, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'5af2f8c9-312e-5b0b-8229-4836eb28bbd6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (375, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 6, N'dbf933e4-7301-5c5e-a3af-644441d741f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (376, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'dbf933e4-7301-5c5e-a3af-644441d741f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (377, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'dbf933e4-7301-5c5e-a3af-644441d741f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (378, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'87208c05-2e40-5a2f-952e-484e8659a28a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (379, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'87208c05-2e40-5a2f-952e-484e8659a28a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (380, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'87208c05-2e40-5a2f-952e-484e8659a28a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (381, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'02a2f58f-1393-50cf-aad1-c1c00dd56114')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (382, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'02a2f58f-1393-50cf-aad1-c1c00dd56114')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (383, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'02a2f58f-1393-50cf-aad1-c1c00dd56114')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (384, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'a594767e-da7e-592e-a675-78274f7637c3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (385, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'a594767e-da7e-592e-a675-78274f7637c3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (386, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'a594767e-da7e-592e-a675-78274f7637c3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (387, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'19ab76ca-f142-5878-835c-08efc17b647b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (388, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'19ab76ca-f142-5878-835c-08efc17b647b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (389, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'7fab74ac-2c27-5ac1-a76d-9ccf80e6e6a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (390, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'7fab74ac-2c27-5ac1-a76d-9ccf80e6e6a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (391, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'7fab74ac-2c27-5ac1-a76d-9ccf80e6e6a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (392, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'd5b2f56c-0846-53e3-ae63-e06cd90916ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (393, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'd5b2f56c-0846-53e3-ae63-e06cd90916ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (394, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'd5b2f56c-0846-53e3-ae63-e06cd90916ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (395, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'6ba4f11c-66ce-5673-9a6f-b7be821b7b4c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (396, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'6ba4f11c-66ce-5673-9a6f-b7be821b7b4c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (397, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'6ba4f11c-66ce-5673-9a6f-b7be821b7b4c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (398, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'2245a8a7-75e2-5005-9a76-2a94c3308432')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (399, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'2245a8a7-75e2-5005-9a76-2a94c3308432')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (400, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'2245a8a7-75e2-5005-9a76-2a94c3308432')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (401, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'2245a8a7-75e2-5005-9a76-2a94c3308432')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (402, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'50af50ab-61ad-5a52-832f-a803906264fc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (403, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'50af50ab-61ad-5a52-832f-a803906264fc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (404, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'50af50ab-61ad-5a52-832f-a803906264fc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (405, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'f704f240-d96a-5b32-a38a-e035d67184df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (406, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'f704f240-d96a-5b32-a38a-e035d67184df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (407, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'f704f240-d96a-5b32-a38a-e035d67184df')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (408, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'b5cccd3c-314f-5b56-8433-548616a9171e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (409, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 2, N'b5cccd3c-314f-5b56-8433-548616a9171e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (410, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'b5cccd3c-314f-5b56-8433-548616a9171e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (411, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'b5cccd3c-314f-5b56-8433-548616a9171e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (412, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'aaddf1c5-34d2-5076-9cf9-063d6dafc470')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (413, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'aaddf1c5-34d2-5076-9cf9-063d6dafc470')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (414, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'aaddf1c5-34d2-5076-9cf9-063d6dafc470')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (415, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'9c4f5376-08c6-553b-ba5f-bf5654a8d6e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (416, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'9c4f5376-08c6-553b-ba5f-bf5654a8d6e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (417, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'73e78e96-9fe1-5393-906d-6a7a076962f9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (418, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'73e78e96-9fe1-5393-906d-6a7a076962f9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (419, N'805d944e-33fa-4bdc-9368-ae809866da1b', 1, N'73e78e96-9fe1-5393-906d-6a7a076962f9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (420, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'a051f5a2-7f23-5738-a8b3-7ee0f0aa458d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (421, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'a051f5a2-7f23-5738-a8b3-7ee0f0aa458d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (422, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'a051f5a2-7f23-5738-a8b3-7ee0f0aa458d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (423, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'3abe758c-c679-56c8-bdbd-8d16a1beeca9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (424, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'3abe758c-c679-56c8-bdbd-8d16a1beeca9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (425, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 1, N'3abe758c-c679-56c8-bdbd-8d16a1beeca9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (426, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'4d441cb0-7905-5226-bf08-57aef0cda2d9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (427, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'4d441cb0-7905-5226-bf08-57aef0cda2d9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (428, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'4d441cb0-7905-5226-bf08-57aef0cda2d9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (429, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'8d63abe0-a4d6-53bf-b2c9-9aba8507e0be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (430, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 2, N'8d63abe0-a4d6-53bf-b2c9-9aba8507e0be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (431, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'1766485e-1ad0-5566-8734-163be067bb87')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (432, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'1766485e-1ad0-5566-8734-163be067bb87')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (433, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'3f0fe44e-63f8-5243-a59d-630cae175263')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (434, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'3f0fe44e-63f8-5243-a59d-630cae175263')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (435, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'3f0fe44e-63f8-5243-a59d-630cae175263')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (436, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'da5ddba6-da2a-5cf0-9b24-c190d272d2a9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (437, N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', 1, N'da5ddba6-da2a-5cf0-9b24-c190d272d2a9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (438, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'da5ddba6-da2a-5cf0-9b24-c190d272d2a9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (439, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'b3cb4d9d-3260-5fc4-8663-5d2ec23eee17')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (440, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'b3cb4d9d-3260-5fc4-8663-5d2ec23eee17')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (441, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'b3cb4d9d-3260-5fc4-8663-5d2ec23eee17')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (442, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 1, N'b3cb4d9d-3260-5fc4-8663-5d2ec23eee17')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (443, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'8da3d2de-2726-59d0-abd7-f9cdb80dd6e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (444, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'8da3d2de-2726-59d0-abd7-f9cdb80dd6e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (445, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'8da3d2de-2726-59d0-abd7-f9cdb80dd6e0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (446, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'eb45d7b1-b2a4-5876-99c0-7e72df808e8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (447, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'eb45d7b1-b2a4-5876-99c0-7e72df808e8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (448, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'7b80365d-d59c-5438-9793-5e176f1d8f4f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (449, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'7b80365d-d59c-5438-9793-5e176f1d8f4f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (450, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'7b80365d-d59c-5438-9793-5e176f1d8f4f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (451, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'7b80365d-d59c-5438-9793-5e176f1d8f4f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (452, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'5f989368-2426-5d61-a67c-d6a7a4a9a4a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (453, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5f989368-2426-5d61-a67c-d6a7a4a9a4a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (454, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'5f989368-2426-5d61-a67c-d6a7a4a9a4a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (455, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'55276562-eb79-5ee4-8178-6c3f522d4013')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (456, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'55276562-eb79-5ee4-8178-6c3f522d4013')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (457, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'55276562-eb79-5ee4-8178-6c3f522d4013')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (458, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'8b4ce4fd-728d-50ca-8318-e9ace3077ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (459, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'8b4ce4fd-728d-50ca-8318-e9ace3077ad6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (460, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'604ae1a6-8b2f-51db-9b0c-9a990b3a8a5f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (461, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'604ae1a6-8b2f-51db-9b0c-9a990b3a8a5f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (462, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'604ae1a6-8b2f-51db-9b0c-9a990b3a8a5f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (463, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'4723631a-3a28-5d42-b6ee-319cd4888135')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (464, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'4723631a-3a28-5d42-b6ee-319cd4888135')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (465, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'4723631a-3a28-5d42-b6ee-319cd4888135')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (466, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'64274a8e-9482-51a3-88bd-84e856afa768')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (467, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'64274a8e-9482-51a3-88bd-84e856afa768')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (468, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'64274a8e-9482-51a3-88bd-84e856afa768')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (469, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'64274a8e-9482-51a3-88bd-84e856afa768')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (470, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'018a19e5-f1d4-53a0-9770-8b0613da2cac')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (471, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'018a19e5-f1d4-53a0-9770-8b0613da2cac')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (472, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'3a86363d-e5e6-58cf-ac00-39298adbacd7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (473, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'3a86363d-e5e6-58cf-ac00-39298adbacd7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (474, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'3a86363d-e5e6-58cf-ac00-39298adbacd7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (475, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'6ee02307-ee67-5e01-bb02-3b81f2d7b6ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (476, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'6ee02307-ee67-5e01-bb02-3b81f2d7b6ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (477, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'6ee02307-ee67-5e01-bb02-3b81f2d7b6ee')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (478, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'c39206da-db48-542d-a125-39aa8217a60a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (479, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'c39206da-db48-542d-a125-39aa8217a60a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (480, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'c39206da-db48-542d-a125-39aa8217a60a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (481, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'c6a869fb-957a-573f-9098-f60dc12fc7b9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (482, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'c6a869fb-957a-573f-9098-f60dc12fc7b9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (483, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'8a510975-db60-593d-8010-2b3c9e5fbd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (484, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'8a510975-db60-593d-8010-2b3c9e5fbd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (485, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'8a510975-db60-593d-8010-2b3c9e5fbd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (486, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'09e8522e-c777-5e39-804f-a43ee5d9115f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (487, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'09e8522e-c777-5e39-804f-a43ee5d9115f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (488, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'09e8522e-c777-5e39-804f-a43ee5d9115f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (489, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'321aba1e-be21-5fe3-a9e0-5d39c2d68f60')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (490, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'321aba1e-be21-5fe3-a9e0-5d39c2d68f60')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (491, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'321aba1e-be21-5fe3-a9e0-5d39c2d68f60')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (492, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'7c497517-90b6-5b4e-94a0-3614b86dc390')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (493, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'7c497517-90b6-5b4e-94a0-3614b86dc390')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (494, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'3d41ed4c-a928-5131-a5f6-4c6a616e4116')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (495, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'3d41ed4c-a928-5131-a5f6-4c6a616e4116')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (496, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'3d41ed4c-a928-5131-a5f6-4c6a616e4116')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (497, N'2dab8cba-b93d-4452-83b2-4db81a4e0950', 1, N'3d41ed4c-a928-5131-a5f6-4c6a616e4116')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (498, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'49d2b497-75af-5b11-891f-35bde178f76e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (499, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'49d2b497-75af-5b11-891f-35bde178f76e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (500, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'49d2b497-75af-5b11-891f-35bde178f76e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (501, N'369ac882-826a-4e42-8201-a166522597ac', 4, N'eb70267a-6a2f-5eda-9915-ef85a1268dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (502, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'eb70267a-6a2f-5eda-9915-ef85a1268dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (503, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'eb70267a-6a2f-5eda-9915-ef85a1268dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (504, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'2f8554dc-5324-5711-b5c6-c56d900a5586')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (505, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'2f8554dc-5324-5711-b5c6-c56d900a5586')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (506, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'8cee5a7f-f07d-56d2-9f3f-a67e62ab5afd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (507, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'8cee5a7f-f07d-56d2-9f3f-a67e62ab5afd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (508, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'8cee5a7f-f07d-56d2-9f3f-a67e62ab5afd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (509, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'527f4b62-db04-5c9f-8104-8f60a76d4c11')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (510, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'527f4b62-db04-5c9f-8104-8f60a76d4c11')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (511, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'c75a85b4-86c7-53eb-90f3-0b256ab2001d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (512, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'c75a85b4-86c7-53eb-90f3-0b256ab2001d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (513, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'c75a85b4-86c7-53eb-90f3-0b256ab2001d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (514, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'c75a85b4-86c7-53eb-90f3-0b256ab2001d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (515, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'f6f7dc8c-7030-57a5-8105-b0e02de847ec')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (516, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'f6f7dc8c-7030-57a5-8105-b0e02de847ec')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (517, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'dae8993d-e009-5f58-9a57-601aaeeb5d9e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (518, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'dae8993d-e009-5f58-9a57-601aaeeb5d9e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (519, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'dae8993d-e009-5f58-9a57-601aaeeb5d9e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (520, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'acb67ce7-0e59-5509-aa27-f42dc4c36573')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (521, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'acb67ce7-0e59-5509-aa27-f42dc4c36573')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (522, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'acb67ce7-0e59-5509-aa27-f42dc4c36573')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (523, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'4c098449-1599-5af8-95ac-97782b11347a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (524, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'4c098449-1599-5af8-95ac-97782b11347a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (525, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'4c098449-1599-5af8-95ac-97782b11347a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (526, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'4c098449-1599-5af8-95ac-97782b11347a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (527, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'4c098449-1599-5af8-95ac-97782b11347a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (528, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'99531510-1fa1-5f45-8088-ab969f79747f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (529, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'99531510-1fa1-5f45-8088-ab969f79747f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (530, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'99531510-1fa1-5f45-8088-ab969f79747f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (531, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'f76c5c23-32c2-51b1-ada6-bd0445a0bf8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (532, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'f76c5c23-32c2-51b1-ada6-bd0445a0bf8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (533, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'f76c5c23-32c2-51b1-ada6-bd0445a0bf8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (534, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'f76c5c23-32c2-51b1-ada6-bd0445a0bf8e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (535, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'd73cf1b8-391c-593d-b134-869e8fc8681b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (536, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'd73cf1b8-391c-593d-b134-869e8fc8681b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (537, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'd73cf1b8-391c-593d-b134-869e8fc8681b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (538, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'd73cf1b8-391c-593d-b134-869e8fc8681b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (539, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'548c3cc2-543c-5db4-95cc-e4168c85efb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (540, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'548c3cc2-543c-5db4-95cc-e4168c85efb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (541, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'548c3cc2-543c-5db4-95cc-e4168c85efb4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (542, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'67bc5863-dc46-535b-9ea2-329286ed4439')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (543, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'67bc5863-dc46-535b-9ea2-329286ed4439')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (544, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'67bc5863-dc46-535b-9ea2-329286ed4439')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (545, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'b050ae4b-5450-5f88-9ecf-e6997dba0a37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (546, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'b050ae4b-5450-5f88-9ecf-e6997dba0a37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (547, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'b050ae4b-5450-5f88-9ecf-e6997dba0a37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (548, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'b050ae4b-5450-5f88-9ecf-e6997dba0a37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (549, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'ad4c8ac9-f121-52f2-95d0-fee36084d721')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (550, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'ad4c8ac9-f121-52f2-95d0-fee36084d721')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (551, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'ad4c8ac9-f121-52f2-95d0-fee36084d721')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (552, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'12904f03-e698-5b2c-8aa0-f4a7dc9a7df6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (553, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'12904f03-e698-5b2c-8aa0-f4a7dc9a7df6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (554, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'12904f03-e698-5b2c-8aa0-f4a7dc9a7df6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (555, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'64b9f3da-ac8b-5f55-9527-c05a6ae30504')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (556, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'64b9f3da-ac8b-5f55-9527-c05a6ae30504')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (557, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'64b9f3da-ac8b-5f55-9527-c05a6ae30504')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (558, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'ae5250f9-cb2a-5e26-905a-3c688fdb96bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (559, N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', 1, N'ae5250f9-cb2a-5e26-905a-3c688fdb96bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (560, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'ae5250f9-cb2a-5e26-905a-3c688fdb96bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (561, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'ae5250f9-cb2a-5e26-905a-3c688fdb96bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (562, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'b3861342-1f07-5d56-894b-3ef4697a3dc4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (563, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'b3861342-1f07-5d56-894b-3ef4697a3dc4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (564, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'05ce6041-d3e7-54e6-b28c-7deb5003c8be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (565, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'05ce6041-d3e7-54e6-b28c-7deb5003c8be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (566, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'05ce6041-d3e7-54e6-b28c-7deb5003c8be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (567, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'05ce6041-d3e7-54e6-b28c-7deb5003c8be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (568, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'819b98c2-3dda-5117-ace7-a0286ad3da8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (569, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'819b98c2-3dda-5117-ace7-a0286ad3da8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (570, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'819b98c2-3dda-5117-ace7-a0286ad3da8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (571, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'6869dcd7-c546-5eea-a9a6-7c537e7189d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (572, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'6869dcd7-c546-5eea-a9a6-7c537e7189d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (573, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'6869dcd7-c546-5eea-a9a6-7c537e7189d1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (574, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'16af6479-52bf-5eb5-836d-d09eac46f837')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (575, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'16af6479-52bf-5eb5-836d-d09eac46f837')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (576, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'16af6479-52bf-5eb5-836d-d09eac46f837')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (577, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'fbbeb7b3-a30c-54de-83a4-a21bb6cf6817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (578, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'fbbeb7b3-a30c-54de-83a4-a21bb6cf6817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (579, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'fbbeb7b3-a30c-54de-83a4-a21bb6cf6817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (580, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'fbbeb7b3-a30c-54de-83a4-a21bb6cf6817')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (581, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'd7bc442a-034f-5c3f-b653-b1276b82bfa0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (582, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'd7bc442a-034f-5c3f-b653-b1276b82bfa0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (583, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'd7bc442a-034f-5c3f-b653-b1276b82bfa0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (584, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'e9c2e138-038e-5b11-b9ba-5af6e8d56693')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (585, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'e9c2e138-038e-5b11-b9ba-5af6e8d56693')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (586, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'e9c2e138-038e-5b11-b9ba-5af6e8d56693')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (587, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'e83eb45b-019d-52af-a1e0-0ec836ad3892')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (588, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'e83eb45b-019d-52af-a1e0-0ec836ad3892')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (589, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'e83eb45b-019d-52af-a1e0-0ec836ad3892')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (590, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'709fcaa5-d7fe-50c6-8ca9-afe26b4a4707')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (591, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'709fcaa5-d7fe-50c6-8ca9-afe26b4a4707')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (592, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'709fcaa5-d7fe-50c6-8ca9-afe26b4a4707')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (593, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'ff77ee29-c49f-596d-83ab-7736b557b007')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (594, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 2, N'ff77ee29-c49f-596d-83ab-7736b557b007')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (595, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'ff77ee29-c49f-596d-83ab-7736b557b007')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (596, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'ff77ee29-c49f-596d-83ab-7736b557b007')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (597, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'eb61cec5-da36-5f8b-925b-41125924fa95')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (598, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'eb61cec5-da36-5f8b-925b-41125924fa95')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (599, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'fdeb0346-4830-52ab-b9b5-38abe64452a1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (600, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'fdeb0346-4830-52ab-b9b5-38abe64452a1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (601, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'fdeb0346-4830-52ab-b9b5-38abe64452a1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (602, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'2cbddb9d-c60a-59c8-8084-1afa77e7226c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (603, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'2cbddb9d-c60a-59c8-8084-1afa77e7226c')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (604, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'd5326e6e-6c70-570b-8080-8740a22b6e84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (605, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'd5326e6e-6c70-570b-8080-8740a22b6e84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (606, N'805d944e-33fa-4bdc-9368-ae809866da1b', 1, N'd5326e6e-6c70-570b-8080-8740a22b6e84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (607, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'5763633c-ddf8-573c-9719-b2e530ad4e39')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (608, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5763633c-ddf8-573c-9719-b2e530ad4e39')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (609, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'e649a36c-77d0-54fd-ad0d-90aaba4034a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (610, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'e649a36c-77d0-54fd-ad0d-90aaba4034a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (611, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'e649a36c-77d0-54fd-ad0d-90aaba4034a2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (612, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'92535e32-8748-5bfa-b808-7b87cbbe2947')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (613, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'92535e32-8748-5bfa-b808-7b87cbbe2947')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (614, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 1, N'92535e32-8748-5bfa-b808-7b87cbbe2947')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (615, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'6d1d6559-d418-55b3-b2c8-6662d6e3e5b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (616, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'6d1d6559-d418-55b3-b2c8-6662d6e3e5b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (617, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'6d1d6559-d418-55b3-b2c8-6662d6e3e5b6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (618, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'f6166b78-5060-52e3-a36a-a9e4f7f6d060')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (619, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'777c4c62-a111-5319-ae2b-9bf1613dfc7d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (620, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 2, N'777c4c62-a111-5319-ae2b-9bf1613dfc7d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (621, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'2b2eb852-d421-52f4-8706-8ce40b53d7af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (622, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'2b2eb852-d421-52f4-8706-8ce40b53d7af')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (623, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'12526e95-b856-5df1-afe6-64672846c1e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (624, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'12526e95-b856-5df1-afe6-64672846c1e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (625, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'12526e95-b856-5df1-afe6-64672846c1e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (626, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'84c3d477-d553-55ba-8715-c20434b6928a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (627, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 1, N'84c3d477-d553-55ba-8715-c20434b6928a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (628, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'f78f8596-d20b-5274-8db7-0373190d76bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (629, N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', 1, N'f78f8596-d20b-5274-8db7-0373190d76bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (630, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'f78f8596-d20b-5274-8db7-0373190d76bf')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (631, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'9282713c-bbb0-5047-b5a1-af44273efc24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (632, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'9282713c-bbb0-5047-b5a1-af44273efc24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (633, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'9282713c-bbb0-5047-b5a1-af44273efc24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (634, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'4a2de454-e314-5b56-aac6-ce6960aad0e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (635, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'4a2de454-e314-5b56-aac6-ce6960aad0e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (636, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'4a2de454-e314-5b56-aac6-ce6960aad0e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (637, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'3b0b2270-8425-5113-b2d1-95afa10e09a0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (638, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'86710ce1-b137-5a68-8d6d-f64deac2660a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (639, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'86710ce1-b137-5a68-8d6d-f64deac2660a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (640, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'86710ce1-b137-5a68-8d6d-f64deac2660a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (641, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'72515323-80c7-54f2-937e-0f1354d52469')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (642, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'72515323-80c7-54f2-937e-0f1354d52469')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (643, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'56819b57-d52b-5eeb-8988-7f741ba27ea0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (644, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'56819b57-d52b-5eeb-8988-7f741ba27ea0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (645, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'56819b57-d52b-5eeb-8988-7f741ba27ea0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (646, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'19805465-8a05-52e7-92a4-56f804ca5ae7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (647, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'19805465-8a05-52e7-92a4-56f804ca5ae7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (648, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'1857517a-bb89-56e0-99e2-fde1b770423f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (649, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'1857517a-bb89-56e0-99e2-fde1b770423f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (650, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'1857517a-bb89-56e0-99e2-fde1b770423f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (651, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'2dbb4ae0-5fd4-5c04-8091-f8e198514a7e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (652, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'2dbb4ae0-5fd4-5c04-8091-f8e198514a7e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (653, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'2dbb4ae0-5fd4-5c04-8091-f8e198514a7e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (654, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'de277925-2774-5e9d-a2c3-20d4bf14801a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (655, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'de277925-2774-5e9d-a2c3-20d4bf14801a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (656, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'de277925-2774-5e9d-a2c3-20d4bf14801a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (657, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'de277925-2774-5e9d-a2c3-20d4bf14801a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (658, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'4e4ca904-0b67-59db-b0f4-f056422d948a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (659, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 1, N'4e4ca904-0b67-59db-b0f4-f056422d948a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (660, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'8404ce4c-921b-51f4-ac59-bf7647074f07')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (661, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'8404ce4c-921b-51f4-ac59-bf7647074f07')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (662, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'8404ce4c-921b-51f4-ac59-bf7647074f07')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (663, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'2ff1738f-dcd7-5971-9d64-cca751f8652d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (664, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'2ff1738f-dcd7-5971-9d64-cca751f8652d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (665, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'2ff1738f-dcd7-5971-9d64-cca751f8652d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (666, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'6fe0b320-f6f6-512e-a9b8-347c21321924')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (667, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'6fe0b320-f6f6-512e-a9b8-347c21321924')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (668, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'6fe0b320-f6f6-512e-a9b8-347c21321924')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (669, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'6f297b3b-92e0-5c3d-b592-5230c5408b4b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (670, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'6f297b3b-92e0-5c3d-b592-5230c5408b4b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (671, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 2, N'15fe0abd-42bf-5982-ba9c-50734f681b28')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (672, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'15fe0abd-42bf-5982-ba9c-50734f681b28')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (673, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'15fe0abd-42bf-5982-ba9c-50734f681b28')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (674, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'a3d3c8f7-c530-5827-8add-83dd37114f92')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (675, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'a3d3c8f7-c530-5827-8add-83dd37114f92')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (676, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'a3d3c8f7-c530-5827-8add-83dd37114f92')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (677, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'97660bb1-f346-58cc-b7c3-8beee9b6dead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (678, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'97660bb1-f346-58cc-b7c3-8beee9b6dead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (679, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'97660bb1-f346-58cc-b7c3-8beee9b6dead')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (680, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'bc67095d-893a-56e6-bdd8-be8df90c8a82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (681, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'bc67095d-893a-56e6-bdd8-be8df90c8a82')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (682, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 6, N'253b04a6-6578-51c9-a331-5de645399968')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (683, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'253b04a6-6578-51c9-a331-5de645399968')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (684, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'253b04a6-6578-51c9-a331-5de645399968')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (685, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'97236689-34a8-55d0-8b2f-1ed85f705f70')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (686, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'97236689-34a8-55d0-8b2f-1ed85f705f70')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (687, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'97236689-34a8-55d0-8b2f-1ed85f705f70')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (688, N'7f23017d-8d14-453f-9c52-391f47cda810', 2, N'db0205fc-cb42-5b11-8eae-d8decf943bd9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (689, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'db0205fc-cb42-5b11-8eae-d8decf943bd9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (690, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'db0205fc-cb42-5b11-8eae-d8decf943bd9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (691, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'4de84275-b922-55ca-9882-a62a81c3968b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (692, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'4de84275-b922-55ca-9882-a62a81c3968b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (693, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'7a629654-1c66-5f45-92c8-0125c952cdbc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (694, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'7a629654-1c66-5f45-92c8-0125c952cdbc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (695, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'7a629654-1c66-5f45-92c8-0125c952cdbc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (696, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'1f5aab83-4992-58b4-bd69-a9c2d6c4f885')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (697, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'1f5aab83-4992-58b4-bd69-a9c2d6c4f885')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (698, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'1f5aab83-4992-58b4-bd69-a9c2d6c4f885')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (699, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'b9dd5c63-94de-536a-b820-30db77a57599')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (700, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 2, N'b9dd5c63-94de-536a-b820-30db77a57599')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (701, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'b9dd5c63-94de-536a-b820-30db77a57599')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (702, N'344eb7bb-ca54-41ec-b768-2feb87593494', 1, N'cae54296-8cf5-5d83-af90-19dcb560b6f8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (703, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'cae54296-8cf5-5d83-af90-19dcb560b6f8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (704, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'f5a68a87-9569-527e-adcc-d6c9915e3f2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (705, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'f5a68a87-9569-527e-adcc-d6c9915e3f2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (706, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'f5a68a87-9569-527e-adcc-d6c9915e3f2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (707, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'904b50e1-f281-56f5-b797-56769d4fd378')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (708, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'904b50e1-f281-56f5-b797-56769d4fd378')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (709, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'904b50e1-f281-56f5-b797-56769d4fd378')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (710, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'a773409d-571b-596a-8335-2f3d1b0354e3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (711, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'a773409d-571b-596a-8335-2f3d1b0354e3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (712, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'a773409d-571b-596a-8335-2f3d1b0354e3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (713, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'c05279a5-5e93-5701-88ef-303bcb23f86e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (714, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'92badc7e-675d-5b24-b6c1-7a5f947452b2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (715, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'92badc7e-675d-5b24-b6c1-7a5f947452b2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (716, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'92badc7e-675d-5b24-b6c1-7a5f947452b2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (717, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'5bce0d7e-57d6-5cd3-aa11-51ea6e939cf3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (718, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'5bce0d7e-57d6-5cd3-aa11-51ea6e939cf3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (719, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5bce0d7e-57d6-5cd3-aa11-51ea6e939cf3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (720, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'26d9ebc4-0f8d-56f1-8b59-bb544d157ee1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (721, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'26d9ebc4-0f8d-56f1-8b59-bb544d157ee1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (722, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'26d9ebc4-0f8d-56f1-8b59-bb544d157ee1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (723, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'ba0b0386-3a92-507e-a5b0-77176dd86bb3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (724, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'ba0b0386-3a92-507e-a5b0-77176dd86bb3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (725, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'64ae5c3f-1c6f-56e4-a813-a24ceb86bb2e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (726, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'64ae5c3f-1c6f-56e4-a813-a24ceb86bb2e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (727, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'64ae5c3f-1c6f-56e4-a813-a24ceb86bb2e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (728, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 3, N'2e5bc2cf-65da-5fa6-be97-94d8882902ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (729, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'2e5bc2cf-65da-5fa6-be97-94d8882902ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (730, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'2e5bc2cf-65da-5fa6-be97-94d8882902ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (731, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 6, N'2ac4c828-a196-5c46-aca3-24c0281709bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (732, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'2ac4c828-a196-5c46-aca3-24c0281709bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (733, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'2ac4c828-a196-5c46-aca3-24c0281709bb')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (734, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'dbfb17ac-a703-5e2e-8998-6a1afc35cffc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (735, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'dbfb17ac-a703-5e2e-8998-6a1afc35cffc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (736, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'3f3f4150-0f2f-5169-bed3-ff32fa8c5ec7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (737, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'3f3f4150-0f2f-5169-bed3-ff32fa8c5ec7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (738, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'3f3f4150-0f2f-5169-bed3-ff32fa8c5ec7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (739, N'344eb7bb-ca54-41ec-b768-2feb87593494', 3, N'ff65b18c-c700-5fca-8372-8d3eaa70b009')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (740, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'ff65b18c-c700-5fca-8372-8d3eaa70b009')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (741, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'ff65b18c-c700-5fca-8372-8d3eaa70b009')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (742, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 2, N'11922bc4-fb78-5e3c-b594-ec74894ef0cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (743, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'11922bc4-fb78-5e3c-b594-ec74894ef0cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (744, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'11922bc4-fb78-5e3c-b594-ec74894ef0cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (745, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'f91b2f14-7953-5ebe-8591-91f7ef6c400f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (746, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'f91b2f14-7953-5ebe-8591-91f7ef6c400f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (747, N'c68bea13-4e97-4e13-bcf8-ed768abbf0d3', 1, N'f91b2f14-7953-5ebe-8591-91f7ef6c400f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (748, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'5dd79f3d-c54a-5506-9728-626cd59c0d40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (749, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 2, N'5dd79f3d-c54a-5506-9728-626cd59c0d40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (750, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'5dd79f3d-c54a-5506-9728-626cd59c0d40')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (751, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 3, N'331b90ce-3232-5a74-b98f-7b587d808759')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (752, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'331b90ce-3232-5a74-b98f-7b587d808759')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (753, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 1, N'331b90ce-3232-5a74-b98f-7b587d808759')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (754, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 2, N'a8947b5d-0484-5220-a8c9-70827f07aac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (755, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 2, N'a8947b5d-0484-5220-a8c9-70827f07aac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (756, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'a8947b5d-0484-5220-a8c9-70827f07aac1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (757, N'fa2399cd-3b9e-4f55-a12f-e454bbb49f63', 1, N'e0bc8ad2-7a0c-5eb7-aa62-a16e58c14dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (758, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'e0bc8ad2-7a0c-5eb7-aa62-a16e58c14dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (759, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'e0bc8ad2-7a0c-5eb7-aa62-a16e58c14dad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (760, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 6, N'69979ab1-ae84-50cf-b9af-5076b7e12901')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (761, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 2, N'69979ab1-ae84-50cf-b9af-5076b7e12901')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (762, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'69979ab1-ae84-50cf-b9af-5076b7e12901')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (763, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'ed322419-1220-58a0-acc2-e58cb5a688e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (764, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'ed322419-1220-58a0-acc2-e58cb5a688e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (765, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'ed322419-1220-58a0-acc2-e58cb5a688e1')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (766, N'c72cc2bf-9585-490f-a8eb-2b53c73b3a20', 1, N'fb9ab9f9-b433-570f-992f-3ba7b693e89f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (767, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'fb9ab9f9-b433-570f-992f-3ba7b693e89f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (768, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'fb9ab9f9-b433-570f-992f-3ba7b693e89f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (769, N'187ef720-c86a-5129-b500-5b1688a4dae9', 2, N'5fb5f985-5404-51a1-9432-a5a4d65f5f68')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (770, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'5fb5f985-5404-51a1-9432-a5a4d65f5f68')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (771, N'369ac882-826a-4e42-8201-a166522597ac', 6, N'32d28db6-efe5-5929-8cb5-7430ff7eba26')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (772, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 2, N'32d28db6-efe5-5929-8cb5-7430ff7eba26')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (773, N'f813c1b7-9ba6-423e-9a25-dc0fcd3f1305', 1, N'32d28db6-efe5-5929-8cb5-7430ff7eba26')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (774, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'652e236e-15da-58ec-a213-97d33c89df4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (775, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 3, N'652e236e-15da-58ec-a213-97d33c89df4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (776, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'652e236e-15da-58ec-a213-97d33c89df4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (777, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'652e236e-15da-58ec-a213-97d33c89df4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (778, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'2cd01d69-3c2e-542d-96ac-ca57b9ba6dd5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (779, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'2cd01d69-3c2e-542d-96ac-ca57b9ba6dd5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (780, N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', 1, N'2cd01d69-3c2e-542d-96ac-ca57b9ba6dd5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (781, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'7a8fba14-55cf-501a-ba59-f689352e4de9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (782, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'7a8fba14-55cf-501a-ba59-f689352e4de9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (783, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'7a8fba14-55cf-501a-ba59-f689352e4de9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (784, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'63587695-e509-54f6-baee-68d2db52a2a8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (785, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'63587695-e509-54f6-baee-68d2db52a2a8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (786, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 1, N'63587695-e509-54f6-baee-68d2db52a2a8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (787, N'aba5a58b-6100-490b-970b-9aaf575e8616', 2, N'a05f0337-42b4-5125-97d3-ab02602f8b38')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (788, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'a05f0337-42b4-5125-97d3-ab02602f8b38')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (789, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'a05f0337-42b4-5125-97d3-ab02602f8b38')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (790, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 2, N'a05f0337-42b4-5125-97d3-ab02602f8b38')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (791, N'7359b207-2979-4997-9347-13b86b1ffdf3', 1, N'b988e70c-a3db-5aef-8e25-565fd9036861')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (792, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 2, N'b988e70c-a3db-5aef-8e25-565fd9036861')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (793, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'b988e70c-a3db-5aef-8e25-565fd9036861')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (794, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'b988e70c-a3db-5aef-8e25-565fd9036861')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (795, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'98024fed-b5c6-5199-bd62-89f85ee26b79')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (796, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'98024fed-b5c6-5199-bd62-89f85ee26b79')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (797, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'98024fed-b5c6-5199-bd62-89f85ee26b79')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (798, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'3e14282f-e2c2-5703-aa5b-4e069ed18cb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (799, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 2, N'3e14282f-e2c2-5703-aa5b-4e069ed18cb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (800, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'3e14282f-e2c2-5703-aa5b-4e069ed18cb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (801, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 3, N'76846a60-13cd-5b1d-be2b-fe754f97ddfd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (802, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 3, N'76846a60-13cd-5b1d-be2b-fe754f97ddfd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (803, N'd3d77240-759c-4de7-8784-8ce90e38447c', 2, N'76846a60-13cd-5b1d-be2b-fe754f97ddfd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (804, N'1758ed47-bfb5-5295-b153-735918483e98', 1, N'4e0c8072-bcaf-584e-9acb-f2e03b07fc84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (805, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'4e0c8072-bcaf-584e-9acb-f2e03b07fc84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (806, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'4e0c8072-bcaf-584e-9acb-f2e03b07fc84')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (807, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'3c9ab009-4bc8-55ba-9257-f357f1a81196')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (808, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'3c9ab009-4bc8-55ba-9257-f357f1a81196')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (809, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'3c9ab009-4bc8-55ba-9257-f357f1a81196')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (810, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'2804e94d-1c15-53d1-af6c-6a0123123d2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (811, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 2, N'2804e94d-1c15-53d1-af6c-6a0123123d2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (812, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'2804e94d-1c15-53d1-af6c-6a0123123d2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (813, N'afaa7bf5-8b3b-4f29-bde1-b7f6a5d46751', 1, N'2804e94d-1c15-53d1-af6c-6a0123123d2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (814, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'3d3efe36-8291-5d7c-af1d-3a045f374cfc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (815, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'3d3efe36-8291-5d7c-af1d-3a045f374cfc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (816, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'3d3efe36-8291-5d7c-af1d-3a045f374cfc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (817, N'369ac882-826a-4e42-8201-a166522597ac', 6, N'67e017e4-8888-5b2c-aaef-02887bd52835')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (818, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 2, N'67e017e4-8888-5b2c-aaef-02887bd52835')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (819, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'67e017e4-8888-5b2c-aaef-02887bd52835')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (820, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'4ec9ef3e-6644-58fc-9518-be1017a3aa37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (821, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'4ec9ef3e-6644-58fc-9518-be1017a3aa37')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (822, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 2, N'3e77876d-6d24-5b0b-b169-1ebb8d4e1019')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (823, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 2, N'3e77876d-6d24-5b0b-b169-1ebb8d4e1019')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (824, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'3e77876d-6d24-5b0b-b169-1ebb8d4e1019')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (825, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'0be86cee-a4b2-59cd-a722-08234bb5a11e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (826, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'0be86cee-a4b2-59cd-a722-08234bb5a11e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (827, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'de179523-a174-5a59-8f42-ee2d2cdd2611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (828, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'de179523-a174-5a59-8f42-ee2d2cdd2611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (829, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'de179523-a174-5a59-8f42-ee2d2cdd2611')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (830, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'47f2d640-1c42-54c0-8d73-fc317ddfb97a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (831, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 1, N'47f2d640-1c42-54c0-8d73-fc317ddfb97a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (832, N'369ac882-826a-4e42-8201-a166522597ac', 5, N'54ab7334-1d11-5f9a-a760-d71a2e41ed8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (833, N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', 1, N'54ab7334-1d11-5f9a-a760-d71a2e41ed8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (834, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'54ab7334-1d11-5f9a-a760-d71a2e41ed8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (835, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'08ececcf-1cd3-5954-bcc8-4c78bed228b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (836, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'08ececcf-1cd3-5954-bcc8-4c78bed228b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (837, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'08ececcf-1cd3-5954-bcc8-4c78bed228b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (838, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'78702a62-34cf-5a6f-8497-14a6b16282cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (839, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'78702a62-34cf-5a6f-8497-14a6b16282cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (840, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'78702a62-34cf-5a6f-8497-14a6b16282cc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (841, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'bd5581c9-b97a-56c8-ab5d-d484792a6ab9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (842, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'9bce92a2-d713-5c89-a64c-e08e136dc43a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (843, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'9bce92a2-d713-5c89-a64c-e08e136dc43a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (844, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'9bce92a2-d713-5c89-a64c-e08e136dc43a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (845, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'2d6d33a0-7d73-56c7-9c80-84c16b1597d9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (846, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'2d6d33a0-7d73-56c7-9c80-84c16b1597d9')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (847, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'6c86fb25-1253-5715-8eb7-ddd68a9143be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (848, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'6c86fb25-1253-5715-8eb7-ddd68a9143be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (849, N'5441aa9b-a23c-4cb9-aa41-5847b56a6281', 1, N'6c86fb25-1253-5715-8eb7-ddd68a9143be')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (850, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'eac14f22-4350-5620-9bb9-7be78b735d55')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (851, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'eac14f22-4350-5620-9bb9-7be78b735d55')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (852, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'b03e31e9-26f3-5eae-9cdb-a66429a258d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (853, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'b03e31e9-26f3-5eae-9cdb-a66429a258d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (854, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'b03e31e9-26f3-5eae-9cdb-a66429a258d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (855, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'a5606101-d68b-556f-8ea6-9217df3ec0fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (856, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'a5606101-d68b-556f-8ea6-9217df3ec0fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (857, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'a5606101-d68b-556f-8ea6-9217df3ec0fd')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (858, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'1461a534-e3ba-551e-b677-3e05531009a4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (859, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'1461a534-e3ba-551e-b677-3e05531009a4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (860, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'1461a534-e3ba-551e-b677-3e05531009a4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (861, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'1461a534-e3ba-551e-b677-3e05531009a4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (862, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'e80f80dd-db83-533f-9633-e2ff2a5bada5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (863, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 1, N'e80f80dd-db83-533f-9633-e2ff2a5bada5')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (864, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'9333fe95-fb09-590c-9fb8-907e77acb89a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (865, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'9333fe95-fb09-590c-9fb8-907e77acb89a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (866, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'9333fe95-fb09-590c-9fb8-907e77acb89a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (867, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'17ba3495-df0a-51f6-8056-58ff2476fa0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (868, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'17ba3495-df0a-51f6-8056-58ff2476fa0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (869, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'17ba3495-df0a-51f6-8056-58ff2476fa0d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (870, N'3fe6818e-b17f-4704-843d-c2f89cc50681', 1, N'168b4d39-7c01-505c-872a-7acf8c5a9805')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (871, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 2, N'168b4d39-7c01-505c-872a-7acf8c5a9805')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (872, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'168b4d39-7c01-505c-872a-7acf8c5a9805')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (873, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'168b4d39-7c01-505c-872a-7acf8c5a9805')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (874, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'c0469b72-61fe-59db-9e7a-52760201da6b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (875, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'c0469b72-61fe-59db-9e7a-52760201da6b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (876, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 3, N'ed3ab6dc-48c5-5a88-b63b-283efb3dcb0b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (877, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'ed3ab6dc-48c5-5a88-b63b-283efb3dcb0b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (878, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 1, N'ed3ab6dc-48c5-5a88-b63b-283efb3dcb0b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (879, N'0f9c51f4-19a4-56e8-a4fb-27ccc394e3f4', 1, N'a7c429ee-a515-5fbe-aab1-6d730b3c4e4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (880, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'a7c429ee-a515-5fbe-aab1-6d730b3c4e4a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (881, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'5d737307-55d6-520a-8094-f7978bc98a85')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (882, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'5d737307-55d6-520a-8094-f7978bc98a85')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (883, N'805d944e-33fa-4bdc-9368-ae809866da1b', 1, N'5d737307-55d6-520a-8094-f7978bc98a85')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (884, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'40b0cd40-9d9d-5584-95dc-926b79a7096a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (885, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'40b0cd40-9d9d-5584-95dc-926b79a7096a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (886, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'859b4d46-fb89-583c-8ad7-f5f39940dc1e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (887, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'859b4d46-fb89-583c-8ad7-f5f39940dc1e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (888, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'859b4d46-fb89-583c-8ad7-f5f39940dc1e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (889, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'20439ebf-eacb-59a0-bb85-b05d91631f23')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (890, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'20439ebf-eacb-59a0-bb85-b05d91631f23')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (891, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 1, N'20439ebf-eacb-59a0-bb85-b05d91631f23')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (892, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'd49fdb3c-7dfe-50f4-b81e-19fd2c1a068d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (893, N'479eb7e9-3063-4e44-a96a-31420204d798', 2, N'd49fdb3c-7dfe-50f4-b81e-19fd2c1a068d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (894, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'd49fdb3c-7dfe-50f4-b81e-19fd2c1a068d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (895, N'7f9b39c6-1822-5213-a2c0-c015abf274eb', 1, N'7ddbe312-7cdb-5129-b076-305918ef42d4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (896, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'0605c6ed-ddc7-57af-8900-0f137b5aac20')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (897, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 2, N'0605c6ed-ddc7-57af-8900-0f137b5aac20')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (898, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'ce2642bd-170e-5a4b-9001-cc49e79273c8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (899, N'e6e01e74-a4d4-41d9-9eaa-d91874db1996', 1, N'ce2642bd-170e-5a4b-9001-cc49e79273c8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (900, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'ce2642bd-170e-5a4b-9001-cc49e79273c8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (901, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'deb81ea1-0e68-5193-8eea-488b02edb92a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (902, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'deb81ea1-0e68-5193-8eea-488b02edb92a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (903, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'deb81ea1-0e68-5193-8eea-488b02edb92a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (904, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'e5cb6067-b6c8-5f65-b31e-dde7b92a50a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (905, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'e5cb6067-b6c8-5f65-b31e-dde7b92a50a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (906, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'e5cb6067-b6c8-5f65-b31e-dde7b92a50a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (907, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'e5cb6067-b6c8-5f65-b31e-dde7b92a50a6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (908, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'f0581c45-8b34-5326-b60a-05abe25aeb2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (909, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'f0581c45-8b34-5326-b60a-05abe25aeb2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (910, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'f0581c45-8b34-5326-b60a-05abe25aeb2f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (911, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'12c7d189-a731-5c82-a067-e2fd16c93870')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (912, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'12c7d189-a731-5c82-a067-e2fd16c93870')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (913, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'12c7d189-a731-5c82-a067-e2fd16c93870')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (914, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'0e41bf6f-2cf7-514e-b4de-b7163157ffb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (915, N'4a03dc72-63cd-46f1-bad2-73075715502d', 2, N'0e41bf6f-2cf7-514e-b4de-b7163157ffb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (916, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'0e41bf6f-2cf7-514e-b4de-b7163157ffb2')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (917, N'a9f7d5fb-2966-4745-b656-eca12d2129c3', 1, N'5bc35d6b-b715-5a45-a9ee-f2eaa6d6e677')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (918, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5bc35d6b-b715-5a45-a9ee-f2eaa6d6e677')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (919, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'5bc35d6b-b715-5a45-a9ee-f2eaa6d6e677')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (920, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (921, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (922, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (923, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (924, N'278e0a25-f280-4df4-a980-f97c5e90e64f', 1, N'b3ab01f9-d7db-5669-a0a0-d8a2d564fee4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (925, N'bbac70a2-5547-42fb-89ad-67925afd5fc7', 1, N'6b6306b1-b204-5cb5-946e-b72d09e9d6fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (926, N'7bb0d01e-0833-4464-8eb6-833cb2db7a70', 2, N'6b6306b1-b204-5cb5-946e-b72d09e9d6fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (927, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'6b6306b1-b204-5cb5-946e-b72d09e9d6fe')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (928, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'a576cbfa-baa1-5936-afb0-69a52676a327')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (929, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'a576cbfa-baa1-5936-afb0-69a52676a327')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (930, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'a576cbfa-baa1-5936-afb0-69a52676a327')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (931, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'a576cbfa-baa1-5936-afb0-69a52676a327')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (932, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'9aa4fd81-05df-5ce8-8912-5b7bf45af3b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (933, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'9aa4fd81-05df-5ce8-8912-5b7bf45af3b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (934, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'9aa4fd81-05df-5ce8-8912-5b7bf45af3b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (935, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'9aa4fd81-05df-5ce8-8912-5b7bf45af3b0')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (936, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'db4cf3fd-af36-560e-b954-aa9d4778afad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (937, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'db4cf3fd-af36-560e-b954-aa9d4778afad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (938, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'db4cf3fd-af36-560e-b954-aa9d4778afad')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (939, N'5c1f9ef7-89a7-4610-ac03-2571a206b27a', 2, N'05481f44-5882-527f-9761-0cf986322958')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (940, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'05481f44-5882-527f-9761-0cf986322958')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (941, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'05481f44-5882-527f-9761-0cf986322958')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (942, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'7d432576-77ba-56b0-ad56-a6315a45a144')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (943, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'7d432576-77ba-56b0-ad56-a6315a45a144')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (944, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'7d432576-77ba-56b0-ad56-a6315a45a144')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (945, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'7d432576-77ba-56b0-ad56-a6315a45a144')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (946, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'20a134a9-ccae-5b7e-9c4d-ef1a5da1bd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (947, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'20a134a9-ccae-5b7e-9c4d-ef1a5da1bd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (948, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'20a134a9-ccae-5b7e-9c4d-ef1a5da1bd24')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (949, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'2d2d5510-4830-5464-ac61-5c4fd365db5b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (950, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'2d2d5510-4830-5464-ac61-5c4fd365db5b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (951, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'2d2d5510-4830-5464-ac61-5c4fd365db5b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (952, N'bf99ce7e-c25d-4e61-9aa2-2dc58c538d61', 2, N'851b7816-6ad8-5f6c-931c-1f59400273b4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (953, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'851b7816-6ad8-5f6c-931c-1f59400273b4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (954, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'851b7816-6ad8-5f6c-931c-1f59400273b4')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (955, N'efa28b25-29de-46cc-a7e6-448e195e2c1e', 1, N'abf2682c-1586-5c51-b0dc-42b9b2b23f08')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (956, N'4d5885aa-84e1-413f-a38b-35e8d9ef8d1e', 1, N'abf2682c-1586-5c51-b0dc-42b9b2b23f08')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (957, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'abf2682c-1586-5c51-b0dc-42b9b2b23f08')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (958, N'29cc9bd5-ccee-4a77-84f7-e2500876a586', 1, N'abf2682c-1586-5c51-b0dc-42b9b2b23f08')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (959, N'77db1a10-d417-5a71-8439-1af19855571e', 1, N'50b8f458-4e38-5b2d-922d-23e8bd34e1e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (960, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'50b8f458-4e38-5b2d-922d-23e8bd34e1e8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (961, N'eaa79892-3d04-4d76-ae33-5110cdf36040', 5, N'939893a6-b8d5-534b-b99d-8ff27ffdb5ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (962, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'939893a6-b8d5-534b-b99d-8ff27ffdb5ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (963, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'939893a6-b8d5-534b-b99d-8ff27ffdb5ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (964, N'a93c18f9-de7c-4243-b250-1a10f6422e69', 1, N'939893a6-b8d5-534b-b99d-8ff27ffdb5ce')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (965, N'c151c6da-01e9-49f1-91c4-3f6f8449fc89', 1, N'8cfd93e0-1426-5fa8-af22-9b02f4ef2ec3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (966, N'67a9f62d-e9d3-4d31-ae24-b4d680bf6757', 2, N'8cfd93e0-1426-5fa8-af22-9b02f4ef2ec3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (967, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'8cfd93e0-1426-5fa8-af22-9b02f4ef2ec3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (968, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'8e83c2c3-3a0b-5d7c-822c-c49c9dd8df2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (969, N'1005397d-1e4d-486d-b9dd-b093289567d1', 1, N'8e83c2c3-3a0b-5d7c-822c-c49c9dd8df2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (970, N'819b956c-68a1-4414-95df-407f58a1af1b', 1, N'8e83c2c3-3a0b-5d7c-822c-c49c9dd8df2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (971, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'8e83c2c3-3a0b-5d7c-822c-c49c9dd8df2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (972, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'580a7ab3-4fb6-574f-a2da-b41cfa9cdabc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (973, N'b886aa83-498f-463d-8a36-c06a8545243f', 1, N'580a7ab3-4fb6-574f-a2da-b41cfa9cdabc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (974, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'580a7ab3-4fb6-574f-a2da-b41cfa9cdabc')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (975, N'50ae09bc-f7b3-4919-b32a-8769744aad95', 1, N'f07ccf86-9d48-5e2a-a1f6-23ca369349d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (976, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'f07ccf86-9d48-5e2a-a1f6-23ca369349d3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (977, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'09680855-922f-5770-8ebc-aa4214ac2db7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (978, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'09680855-922f-5770-8ebc-aa4214ac2db7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (979, N'fb91c072-7983-4d5e-bf7a-120c6ee9a2f8', 1, N'09680855-922f-5770-8ebc-aa4214ac2db7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (980, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'09680855-922f-5770-8ebc-aa4214ac2db7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (981, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'a08beb45-3626-5344-bd0a-0bfe5685ae35')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (982, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'a08beb45-3626-5344-bd0a-0bfe5685ae35')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (983, N'f1b1ada0-ba8f-4286-89c2-ca10b73c04e1', 1, N'a08beb45-3626-5344-bd0a-0bfe5685ae35')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (984, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'a08beb45-3626-5344-bd0a-0bfe5685ae35')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (985, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'09a6cc89-1bdc-54d8-8524-15cc329348b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (986, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'09a6cc89-1bdc-54d8-8524-15cc329348b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (987, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 1, N'09a6cc89-1bdc-54d8-8524-15cc329348b3')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (988, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'2bd74a84-e865-5316-83e9-452434215177')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (989, N'd320afa7-8a77-43c4-9303-758e68b1523a', 1, N'2bd74a84-e865-5316-83e9-452434215177')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (990, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'551cf3cc-de03-5a6d-98bf-8cc3c0d04e8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (991, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'551cf3cc-de03-5a6d-98bf-8cc3c0d04e8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (992, N'7101f2bd-5a68-4c31-bb96-d250b2f4127f', 1, N'551cf3cc-de03-5a6d-98bf-8cc3c0d04e8f')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (993, N'344eb7bb-ca54-41ec-b768-2feb87593494', 2, N'7e2792fb-0db0-5f38-b623-9fd1c6b3ff25')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (994, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'7e2792fb-0db0-5f38-b623-9fd1c6b3ff25')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (995, N'4235bf6a-9ad5-4fc7-baae-90112b1c7aa6', 2, N'7e2792fb-0db0-5f38-b623-9fd1c6b3ff25')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (996, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'a759a0d8-5ba3-5e88-842c-a17c2441230e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (997, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'a759a0d8-5ba3-5e88-842c-a17c2441230e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (998, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'a759a0d8-5ba3-5e88-842c-a17c2441230e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (999, N'e8dbe9bd-2d14-4d01-aaf3-912baa8cd321', 1, N'a759a0d8-5ba3-5e88-842c-a17c2441230e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1000, N'187ef720-c86a-5129-b500-5b1688a4dae9', 1, N'5eb174b6-961e-5b02-8cd9-1a27b2f81f2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1001, N'5f225bc2-bbfc-4e30-8eee-83e4c3a16ad3', 1, N'5eb174b6-961e-5b02-8cd9-1a27b2f81f2b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1002, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'6a1b2754-9f88-5fa1-8c27-23110488a533')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1003, N'43125318-b932-48e2-ad1a-d2f0b18b2922', 1, N'6a1b2754-9f88-5fa1-8c27-23110488a533')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1004, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'6a1b2754-9f88-5fa1-8c27-23110488a533')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1005, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'11317bb7-4dc3-54aa-8597-bbf43cd2fa8d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1006, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'11317bb7-4dc3-54aa-8597-bbf43cd2fa8d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1007, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'11317bb7-4dc3-54aa-8597-bbf43cd2fa8d')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1008, N'b9140f29-b404-492d-a637-52e2d047021d', 1, N'dc4e53c4-8d20-5f39-8dd1-5c64846f595b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1009, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'dc4e53c4-8d20-5f39-8dd1-5c64846f595b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1010, N'd6a8e2f3-7799-4898-9330-3bbd407c2c22', 1, N'dc4e53c4-8d20-5f39-8dd1-5c64846f595b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1011, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'dc4e53c4-8d20-5f39-8dd1-5c64846f595b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1012, N'95d061ce-3c3c-4627-93c6-17a5516c6f21', 1, N'dcfab264-2e64-5d08-bfdf-af3b9c9a7f33')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1013, N'5ae564b8-cfbb-472a-bac1-c1a4f980e47a', 1, N'dcfab264-2e64-5d08-bfdf-af3b9c9a7f33')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1014, N'a5ed4ee7-0bf2-4817-b499-2392ef1ee2ab', 1, N'b2421a56-7174-5588-bc98-5109a814cd7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1015, N'e7a5d153-0224-49d3-b9cd-d39d5b975264', 1, N'b2421a56-7174-5588-bc98-5109a814cd7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1016, N'849e9965-6092-4080-9b1f-5dbd33074d66', 1, N'b2421a56-7174-5588-bc98-5109a814cd7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1017, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'b2421a56-7174-5588-bc98-5109a814cd7a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1018, N'd92f8cb2-d58c-5e1c-8703-4bec41610b3f', 2, N'd13c9f07-213e-56d4-a7aa-d09a2ea922f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1019, N'e6391c3a-daeb-42f8-9f32-a3f93a81a0e2', 1, N'd13c9f07-213e-56d4-a7aa-d09a2ea922f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1020, N'1a3ffe2f-28a4-42ef-afc2-c31fa9116efe', 1, N'd13c9f07-213e-56d4-a7aa-d09a2ea922f7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1021, N'89ee3120-c4d2-4805-9798-a10543be5d4c', 2, N'bf99062e-6bd9-5a59-92a2-340fa815d0ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1022, N'd93a4b50-c5bd-4bfa-aa1f-8db1c5f8f33b', 1, N'bf99062e-6bd9-5a59-92a2-340fa815d0ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1023, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'bf99062e-6bd9-5a59-92a2-340fa815d0ed')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1024, N'b8b60bf5-75f9-4558-9d04-5f2d9435ca11', 1, N'5822db34-bbe6-5e86-be0a-6071c6f0c19b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1025, N'9468fd1e-e90f-4c77-92d8-62a731273fec', 1, N'5822db34-bbe6-5e86-be0a-6071c6f0c19b')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1026, N'5dded1df-a7bc-4b68-b0f8-f308a755a66a', 1, N'a42f081b-c539-5e15-a1f9-429ae189f766')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1027, N'89824cea-06f6-4f28-b45e-c39e75e90054', 1, N'a42f081b-c539-5e15-a1f9-429ae189f766')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1028, N'479eb7e9-3063-4e44-a96a-31420204d798', 1, N'a42f081b-c539-5e15-a1f9-429ae189f766')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1029, N'aba5a58b-6100-490b-970b-9aaf575e8616', 1, N'a1932df5-1730-5969-a618-6501e9867c21')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1030, N'bd059068-fa26-4d89-82e2-29a6e0b42f5c', 1, N'a1932df5-1730-5969-a618-6501e9867c21')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1031, N'b0f2783f-787e-4ca7-b382-1ab0bf4f1661', 1, N'a1932df5-1730-5969-a618-6501e9867c21')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1032, N'a419ef64-81f5-4a8f-9686-a645def973c8', 2, N'a83cf259-24f6-54bb-b643-e313b64e6bb8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1033, N'ca56c07e-b903-4c0c-8e42-464ab473978f', 1, N'a83cf259-24f6-54bb-b643-e313b64e6bb8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1034, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'a83cf259-24f6-54bb-b643-e313b64e6bb8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1035, N'58aca878-3708-4597-9c91-0cc28d883626', 2, N'a83cf259-24f6-54bb-b643-e313b64e6bb8')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1036, N'32022197-60ed-48ae-a398-f56487fc7b3c', 2, N'd8383b5a-2db0-5c47-b248-cc0e8cea552a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1037, N'13e20f59-2576-46b0-ab47-2c4635cada1a', 1, N'd8383b5a-2db0-5c47-b248-cc0e8cea552a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1038, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'590b226f-96c0-5b4a-9a2a-a5f101c34de7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1039, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'590b226f-96c0-5b4a-9a2a-a5f101c34de7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1040, N'8b11b01f-9272-4dbd-a469-9f8371600b30', 1, N'590b226f-96c0-5b4a-9a2a-a5f101c34de7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1041, N'4a03dc72-63cd-46f1-bad2-73075715502d', 1, N'590b226f-96c0-5b4a-9a2a-a5f101c34de7')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1042, N'7f23017d-8d14-453f-9c52-391f47cda810', 1, N'476483e2-861c-5cd1-99c8-11f021aabe1a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1043, N'a419ef64-81f5-4a8f-9686-a645def973c8', 1, N'476483e2-861c-5cd1-99c8-11f021aabe1a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1044, N'd3d77240-759c-4de7-8784-8ce90e38447c', 1, N'476483e2-861c-5cd1-99c8-11f021aabe1a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1045, N'58aca878-3708-4597-9c91-0cc28d883626', 1, N'476483e2-861c-5cd1-99c8-11f021aabe1a')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1046, N'702ca8ad-f577-45b0-a94c-66dc375fe1ac', 1, N'e2b74918-568a-576a-be32-82bbc4ce13e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1047, N'6c8ae0c6-efb3-4037-a0d1-6813456eb6d4', 1, N'e2b74918-568a-576a-be32-82bbc4ce13e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1048, N'f925b947-7012-469a-a667-b0d1bd042333', 1, N'e2b74918-568a-576a-be32-82bbc4ce13e6')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1049, N'9598f551-0d39-4274-899d-41ddccdaaad0', 1, N'9705ef9a-f911-5556-bcee-cf8d5975909e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1050, N'bcd29789-2f53-4c87-add4-042b30c42c3d', 2, N'9705ef9a-f911-5556-bcee-cf8d5975909e')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1051, N'2ba246c5-f190-53b1-9da3-098b9c60cafd', 1, N'5f719dd1-a439-577d-8ccd-de43b2a93222')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1052, N'891fd68d-2f2a-47b7-bc56-b1ad10236e6c', 2, N'5f719dd1-a439-577d-8ccd-de43b2a93222')
GO
INSERT [dbo].[Servings] ([ServingID], [FoodID], [Factor], [MealID]) VALUES (1053, N'279b4c51-49e5-5e41-a777-02e340a7cf59', 1, N'5f719dd1-a439-577d-8ccd-de43b2a93222')
GO
SET IDENTITY_INSERT [dbo].[Servings] OFF
GO

-- ============================================================
-- Coaches
-- ============================================================
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'Marcus Rivera', N'M', CAST(N'1992-04-12' AS Date), 178, 76, CAST(N'2026-01-01T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'Elena Morales', N'F', CAST(N'1994-08-23' AS Date), 165, 59, CAST(N'2026-01-02T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'David Chen', N'M', CAST(N'1989-11-03' AS Date), 181, 82, CAST(N'2026-01-03T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'Hannah Bennett', N'F', CAST(N'1995-02-17' AS Date), 168, 61, CAST(N'2026-01-04T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'Carlos Mendoza', N'M', CAST(N'1991-06-29' AS Date), 175, 74, CAST(N'2026-01-05T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'Priya Patel', N'F', CAST(N'1993-09-14' AS Date), 162, 56, CAST(N'2026-01-06T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'Nathan Brooks', N'M', CAST(N'1987-01-25' AS Date), 184, 86, CAST(N'2026-01-07T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'Sofia Reyes', N'F', CAST(N'1996-12-08' AS Date), 160, 54, CAST(N'2026-01-08T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'Liam Gallagher', N'M', CAST(N'1990-07-19' AS Date), 180, 79, CAST(N'2026-01-09T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'Maya Lin', N'F', CAST(N'1997-03-30' AS Date), 164, 57, CAST(N'2026-01-10T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'Rafael Santos', N'M', CAST(N'1988-10-11' AS Date), 176, 78, CAST(N'2026-01-11T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'Chloe Park', N'F', CAST(N'1998-05-05' AS Date), 167, 60, CAST(N'2026-01-12T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'Owen Mitchell', N'M', CAST(N'1993-02-28' AS Date), 186, 88, CAST(N'2026-01-13T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'Isabella Cruz', N'F', CAST(N'1991-12-21' AS Date), 159, 55, CAST(N'2026-01-14T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'Kenji Takahashi', N'M', CAST(N'1994-06-02' AS Date), 173, 72, CAST(N'2026-01-15T00:00:00.000' AS DateTime), NULL)
GO
INSERT [dbo].[Coaches] ([CoachID], [FullName], [Gender], [BirthDate], [Height], [Weight], [DateRecorded], [ImageURL]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'Amara Okafor', N'F', CAST(N'1995-11-16' AS Date), 170, 64, CAST(N'2026-01-16T00:00:00.000' AS DateTime), NULL)
GO

-- ============================================================
-- CoachPreferredMealPlans (1-3 per coach)
-- ============================================================
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'95cb0df2-5ba9-533b-bb33-713f9e6f0b94')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'd8680bc5-3195-4ef8-ae42-0bb6c5b96016')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'dd8237a2-e90a-5bf6-bf05-591e961ba4ee')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'1f1e7e51-f647-4d56-9a46-aae1c992ec24')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'f9949cea-bad1-4629-a720-07801701c3d9')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'6a8cecb5-ee47-4c6f-bd40-a2ec6625d6d4')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'7590697f-7e5a-4d8e-817d-03f444128294')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'eedc0825-b8f4-45d1-8102-e24c03366980')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'3a3ab3b7-7f3e-48e0-a7c6-c0d24488ba16')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'73039b3a-d923-45e7-8f28-ee4166ab9f4c')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'9af9f8a2-6a7f-4203-958b-4b69a1fa6321')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'53011172-fa02-461e-95c2-54512f084c90')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'c027862f-a205-5f8f-a0fe-717a511a74b1')
GO
INSERT [dbo].[CoachPreferredMealPlans] ([CoachID], [MealPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'273a0ffe-dcc6-56a8-ba4d-72a17369d9aa')
GO

-- ============================================================
-- Workouts
-- ============================================================
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'c1bad9e9-932b-495a-903d-997790e6ef0a', N'Airplane Lunge', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ea08a60e-9aac-4f8d-afa2-2db89c469065', N'Alternate Single Leg Raises', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'01a4f0f3-b91a-4cea-a945-f7c992a228f7', N'Alternating Toe Touch', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'df5ad486-a816-5479-84f8-38ce3ede8efa', N'Arm Circles & Wrist Rotations', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'088ab323-7429-45e5-b7e2-6900c999d260', N'Bicycles', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'317c47a7-775a-4f2b-a6f4-56bae1d9c80a', N'Boat Hold', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'631ed5b0-b8f9-4494-96e4-ce317928a4f5', N'Burpee', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'01742b0a-e507-4a4e-a6b6-41f50ad5c1f6', N'Butt Kicker', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'6df3109d-0add-4a86-afbd-0f6854146cd1', N'Chair Crunches', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad1b6189-a83b-5efa-a85b-f14b9eb16055', N'Chair Dips (Upright)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'5d45e7b0-aad8-42ba-a1e3-2067271ae84d', N'Chair Sit Ups', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'bee28886-d5c6-43d4-ad23-2b6e8664eb39', N'Crab Lunge to Squat Jump', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'322eccd4-f434-4e9f-95ed-d2cccbf59c53', N'Crucifix workout', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'6956ff65-be1d-59a8-986f-c6bb1f4b18e8', N'DB Bicep Curls (Supinated)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'db2d601d-b36f-5f9f-9c39-fd37e8aabad0', N'DB Calf Raises', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'5c397973-34d8-5c3d-9cad-8747cc03d8c9', N'DB Chair Squats', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ec905cc0-0e03-5184-a36f-3cf2df171ba7', N'DB Floor Press', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'217ff9ca-fba5-5f53-9703-356071aac854', N'DB Hammer Curls', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'62015e0a-b214-56a3-9e5c-d488d0c717f1', N'DB Romanian Deadlifts', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b772b10c-93f5-5f29-93b7-5f1ebd2f71cf', N'DB Split Squats', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'3a8aed47-f0ce-5ed6-acb3-69ec4556dc02', N'Decline Push-Ups', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'0fb8a0a6-c095-56a3-a470-aff2ea8e353f', N'Deficit DB Calf Raises', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2293ec07-d053-40ab-981e-eb1e9d9ba309', N'Fast Feet', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'c942e73e-69f6-52b6-8148-48912844b381', N'Flutter Kicks', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'cdf3f59d-8e62-4c1a-bd36-215fb6194660', N'Forearm Plank Reach', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'67b7e39c-fc37-4336-8554-5658ffa37e2d', N'Forearm Plank Reach-Out', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'59da101d-0d4a-5bfb-abb0-41498b96ef5d', N'Forward-Lean Chair Dips', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4b69fe8e-26cb-5f95-aaed-ff34a55bb461', N'Frog Squats', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'cff99e1c-202f-4f4f-b36c-3bc27366e532', N'Frogger', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'46b7ad5d-767d-4673-ad36-6237fd81b63a', N'Glute Bridge', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'12244e42-084a-54c3-aa45-b4880dc7be64', N'Glute Bridges', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'd78a5eeb-50c3-418e-9f80-752808ce8902', N'Good Morning workout', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4e8c0003-89a3-474f-9727-f29db4e9b6ac', N'Hand Walk-Out', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ab19f58d-2899-593c-8071-766b789d78d2', N'Heavy DB Farmer Holds', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad3fb429-e500-436d-9b81-7c7c5b5236f4', N'High Knee', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'19fb330f-1602-4df1-9641-614cc485ec6e', N'High Knee Taps', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'bb9a9c34-0c71-4044-a1d0-0b168e7d3634', N'Hip Opener', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f50592da-ed70-5c21-bfa2-ee58cf80a587', N'Hip Thrusts', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2a3bd1f7-ad01-541c-bd1e-5c87ced66b25', N'In-and-Out Crunches', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'146c5578-72e6-4760-ad52-09af79cfb690', N'Inchworm', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'03a9c1d5-8a0a-4448-84c6-91af22006657', N'Inchworm to Plank Shoulder', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ae6db2ed-28ce-58b0-b56d-62bdb8b35e05', N'Incline Push-Ups', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'5bc1639d-826f-480d-9890-206fd9374269', N'Jumping Jack', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'09dbb877-d9d6-454c-915f-de93f48efbc1', N'Jumping Lunge', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'3c0a1771-ede2-5129-94a8-faf73aabaf6c', N'Knee Push-Ups on Parallettes', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'926e5091-c94d-4fac-aa97-1a61631ebc58', N'Lateral Lunge to Single-Leg Hop (Left)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad8ad38a-6644-43e8-a0c2-4ff5527a3988', N'Lateral Lunge to Single-Leg Hop (Right)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8cb90193-e8be-4c7a-b318-cfefd061111b', N'Laying Knee Raises', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'56752f93-76c7-56f4-b276-297da7daab58', N'Leaning DB Lateral Raises', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'7ffecc67-4155-580f-a745-1967873be068', N'Light Jog / High Knees', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'9ff4dfe9-745d-47f8-bf6e-793776991c54', N'London Bridge', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'92f41079-a570-432b-a84b-63e910fd3c24', N'Mountain Climber', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f7f85aba-ec3e-5bb4-a16b-8a84783df1e8', N'Overhead DB Tricep Extension', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ecf3ddd6-b99c-5ec0-a53f-183ddaa1c4b9', N'Pedal Puller Rows', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', N'Plank', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'17fffc70-4e81-421e-b582-d72f797212bb', N'Plank Jack', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b5e9a9a0-75f7-4758-a84e-a67efb91f3c9', N'Plank Jack to Rotation', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'533fa9e2-3765-457b-afa6-5a281a4c87d4', N'Plank Knee-to-Elbow', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'79ddf369-0507-4178-9160-5b45a210c417', N'Plank Skater', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'044b5e86-bc5a-455b-97d7-2d7e7ba26982', N'Plank pike', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4097a95e-f6a3-4954-bf10-85709ce51495', N'Pop Squat', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fdc5a6a2-7aa3-41c8-9524-bba7f6232520', N'Power Jack', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'53807878-9aef-4678-b37e-07c171af1111', N'Push-Up', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8430100d-d344-49c9-8296-12c679a87dd4', N'Push-Up to Pike Toe Touch', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'0b9b3f9e-5f4c-4589-812d-bf2fb475dd20', N'Reach Ups', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'379635a6-f4b8-5862-a523-f2e9dc090d70', N'Regular Push-Ups (3s Down)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'd6663bdc-6835-5490-9f38-1694ca378856', N'Reverse-Grip DB Curls', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'8bb4f613-b60f-4a2e-b8d6-f4fe4e28b342', N'Russian Twist', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f1296fcc-6441-4f7b-b4eb-c5fd2acb0491', N'Scissor Step', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2f4219a9-fb3a-4a0b-bf3c-c9b748582083', N'Seal Jack', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'6e5fec1c-3c5e-5837-8997-06069e74b1aa', N'Seated DB Overhead Press', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'76e642a8-2a9a-5fdc-b5dc-42aaee79fc2c', N'Seated DB Reverse Wrist Curls', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'796965b4-02eb-4e5b-97c4-db60b5652f80', N'Seated In & Outs', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'dd32c307-7238-47b1-9caa-3fb1b8ac884c', N'Seated Leg Flutters', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fe87a1d4-b92f-470c-9925-a4208a247064', N'Shadow Boxing', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'c30ec02b-ee93-4041-905d-966e8acd6b8a', N'Shoulder Tap', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2f6c29ce-a17c-4c66-9267-35a09ea5f02a', N'Side Plank Crunch (Left)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f3cf5826-7540-46a2-94d4-853b50d85367', N'Side Plank Crunch (Right)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b9928e37-904e-4bc3-af7b-c9106e936216', N'Skater', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'7c58d4a1-5241-4ebc-b198-7d3bd141d905', N'Squat', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'19f414a8-1de7-4293-bdd3-ff12321dfa3a', N'Squat Jump', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f5dbf166-a3a3-406a-9f8a-4cc6e7f5035d', N'Squat Pulse', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ed58b2c3-3090-4775-a6e4-f30e1e539fbb', N'Squat Thrust', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'fed6d0e2-07af-4244-9f8f-70d4986ee034', N'Squat to Twisting Crunch', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'efdf2c0a-7227-54b5-845e-fba96fb03fd7', N'Standing Braced DB Rows', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'7fa3f5b7-dbae-58bb-93f5-37bbe51c0b51', N'Standing DB Shrugs', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'66e9d10d-0efc-4e22-8248-3c29f3cba089', N'Star Crunches', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ed87c21a-1806-42eb-9c40-0ea4d77ce0e6', N'Star Jump', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'90d255cc-6fb4-49d6-abb7-84033fb9a99f', N'Stationary Lunge (Left)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'b6a27471-a486-4ce3-8e61-4f48c3c695f8', N'Stationary Lunge (Right)', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'275da15a-d4d4-4a87-bd7c-e8a4f1bbc35a', N'Sumo Squat with Punch', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'69eb6bfa-337c-4c31-b6dd-2f8e86fd44e0', N'Superman workout', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'97d56eca-d02e-50d1-b5c1-66df7c9d22bd', N'Switching Lunges', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4f212846-0dbe-425e-a21e-695f204474d3', N'Thigh Crunch', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'f5d8452e-67fa-4cc5-9e5f-d4511e8dd835', N'Toe Tap', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'ad7435ed-b35b-4a56-9781-7d5039222e1c', N'Toe Touches', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'2a20026b-e648-5d8d-bbc3-33da92bfd4a3', N'Torso Twists', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4b04f9c0-2884-403d-9a87-e428aed07d94', N'Tuck-Up', NULL)
GO
INSERT [dbo].[Workouts] ([WorkoutID], [Name], [GifURL]) VALUES (N'4a20253a-4a50-5078-83b0-4f4535337813', N'Wall Sit', NULL)
GO

-- ============================================================
-- WorkoutPlans
-- ============================================================
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'PPL Rotation A - Push', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'PPL Rotation A - Pull (Back, Traps & Forearms)', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'PPL Rotation A - Legs', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'PPL Rotation A - Upper (Hypertrophy & Forearms)', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'PPL Rotation A - Lower & Core', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'PPL Rotation B - Push', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'PPL Rotation B - Pull (Back, Traps & Forearms)', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'PPL Rotation B - Legs', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'PPL Rotation B - Upper (Lower Chest & Forearms)', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'PPL Rotation B - Lower & Core', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'Lower Body Strength Circuit', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'Complete Core & Abs Finisher', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'HIIT Full-Body Bodyweight Burn', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'Bodyweight Cardio Bootcamp', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'Moderate Intensity Cardio Flow', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'High Intensity Strength & Conditioning', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'High Intensity Cardio Sprint', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'Endurance Strength & Conditioning', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'Cardio + Core Circuit', NULL)
GO
INSERT [dbo].[WorkoutPlans] ([WorkoutPlanID], [Name], [ImageURL]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'Forearms, Grip & Core Express', NULL)
GO

-- ============================================================
-- WorkoutRoutines
-- ============================================================
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f75976e4-5869-5234-84d0-082e911d0e45', 45, N'7ffecc67-4155-580f-a745-1967873be068', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 30, N'df5ad486-a816-5479-84f8-38ce3ede8efa', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 45, N'2a20026b-e648-5d8d-bbc3-33da92bfd4a3', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 45, N'379635a6-f4b8-5862-a523-f2e9dc090d70', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 60, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2ba3da2c-ca0a-5954-91e9-cdd74db61d24', 50, N'3c0a1771-ede2-5129-94a8-faf73aabaf6c', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 90, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'7c3d7d88-b3ae-5f9b-a0ec-234686c95039', 50, N'ec905cc0-0e03-5184-a36f-3cf2df171ba7', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'1ce6dab3-dc07-5fb2-bc97-eadbd0414246', 45, N'6e5fec1c-3c5e-5837-8997-06069e74b1aa', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b1a46ab8-3603-5423-8e0b-467029a416a4', 45, N'ad1b6189-a83b-5efa-a85b-f14b9eb16055', 34, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b13537f2-2fea-5ab6-bb29-d1e3a6418423', 60, N'56752f93-76c7-56f4-b276-297da7daab58', 20, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a8358d94-4635-592f-8bdd-30c9e7a1a77f', 60, N'efdf2c0a-7227-54b5-845e-fba96fb03fd7', 48, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e1647be3-898d-5e74-b270-5ae628a29d8d', 50, N'7fa3f5b7-dbae-58bb-93f5-37bbe51c0b51', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c24b9bec-cd69-5cec-9d7b-5741922ad0d0', 45, N'217ff9ca-fba5-5f53-9703-356071aac854', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e651941a-24d9-5a44-86fd-920e08ea1e3a', 45, N'd6663bdc-6835-5490-9f38-1694ca378856', 24, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'3aac377f-0d89-521a-b643-20bbb2aa445b', 50, N'ecf3ddd6-b99c-5ec0-a53f-183ddaa1c4b9', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'43f77b6f-e6f3-5f42-ae72-4a1eccd4066b', 45, N'6956ff65-be1d-59a8-986f-c6bb1f4b18e8', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'951521dc-4476-539d-9be4-343a125f38c4', 45, N'ab19f58d-2899-593c-8071-766b789d78d2', 24, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5b0b68ad-894e-54af-bda3-64278b281a6f', 50, N'5c397973-34d8-5c3d-9cad-8747cc03d8c9', 52, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'583b3aa3-19c6-5ede-87e1-5cd8522e031e', 50, N'97d56eca-d02e-50d1-b5c1-66df7c9d22bd', 42, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'bb503cf6-6ae5-5883-a21f-77c71d9e4022', 45, N'4b69fe8e-26cb-5f95-aaed-ff34a55bb461', 36, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'6cb581ca-df7e-58b8-8d4c-cef2fbb81232', 55, N'f50592da-ed70-5c21-bfa2-ee58cf80a587', 46, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'1a1fca29-5563-5bdb-a8e9-2b8553b53ffa', 45, N'db2d601d-b36f-5f9f-9c39-fd37e8aabad0', 24, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b981e34b-d197-586b-b6b5-694dec8de061', 60, N'4a20253a-4a50-5078-83b0-4f4535337813', 18, 1, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'1e085b0c-ca67-5748-8810-016bf64b2626', 45, N'ae6db2ed-28ce-58b0-b56d-62bdb8b35e05', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'fced872b-b393-5e43-9f91-b0cd272d46e7', 50, N'ec905cc0-0e03-5184-a36f-3cf2df171ba7', 40, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'4145a740-8561-5d0d-b7d8-942d3998771c', 50, N'efdf2c0a-7227-54b5-845e-fba96fb03fd7', 16, 1, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a9ce4b4c-070f-5d0b-b122-0be14bff3f8d', 50, N'6956ff65-be1d-59a8-986f-c6bb1f4b18e8', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'94c36f31-2d6a-595d-b427-7b42620f0f4e', 45, N'76e642a8-2a9a-5fdc-b5dc-42aaee79fc2c', 16, 2, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd0c9ab57-2b39-566c-99f1-b72d56aff565', 50, N'62015e0a-b214-56a3-9e5c-d488d0c717f1', 50, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c67f37b2-5a4a-58f0-bd77-02bb506fa941', 60, N'b772b10c-93f5-5f29-93b7-5f1ebd2f71cf', 46, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'68cd0ee0-3b02-5202-9b89-0c42adbd5fcc', 50, N'12244e42-084a-54c3-aa45-b4880dc7be64', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a13ee1a7-70f9-5120-acdf-9db2b67a1ae6', 40, N'c942e73e-69f6-52b6-8148-48912844b381', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e21151ac-6692-50ff-9dd8-142660ee0a21', 45, N'2a3bd1f7-ad01-541c-bd1e-5c87ced66b25', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'99082683-e54d-592d-89e5-c7331befa42f', 50, N'3a8aed47-f0ce-5ed6-acb3-69ec4556dc02', 34, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e955b7d1-1b0c-5fbd-b7de-25e848caa064', 50, N'ec905cc0-0e03-5184-a36f-3cf2df171ba7', 50, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e36d5c96-4617-57b3-bdef-98507916068a', 45, N'f7f85aba-ec3e-5bb4-a16b-8a84783df1e8', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'dc2faa64-3420-5cc4-9fb1-b55a2ceea760', 60, N'56752f93-76c7-56f4-b276-297da7daab58', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c3fe8293-21fb-5e14-be32-a8d3907eb5dd', 50, N'5c397973-34d8-5c3d-9cad-8747cc03d8c9', 54, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5a6c4646-a5ba-538d-b32f-9142fc1209c9', 55, N'f50592da-ed70-5c21-bfa2-ee58cf80a587', 48, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5ffde75d-5473-5a35-af74-88ef2a086549', 50, N'4b69fe8e-26cb-5f95-aaed-ff34a55bb461', 40, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c332abd1-4737-5f7e-abe9-91925a15ada4', 50, N'0fb8a0a6-c095-56a3-a470-aff2ea8e353f', 32, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'99058a62-0ed8-5c5a-90c2-026eedadc21e', 60, N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'187cf304-d11f-570f-b741-fb12f4e9f01d', 45, N'ae6db2ed-28ce-58b0-b56d-62bdb8b35e05', 34, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f906f630-d06e-5aeb-bfd3-843962f6f316', 50, N'ecf3ddd6-b99c-5ec0-a53f-183ddaa1c4b9', 38, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'420513ed-029d-5047-879f-147bf1e8ce89', 50, N'59da101d-0d4a-5bfb-abb0-41498b96ef5d', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'52322d79-b158-5e6f-a69e-47914fc3eaa8', 50, N'0fb8a0a6-c095-56a3-a470-aff2ea8e353f', 30, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd6d9d73c-8773-58da-a823-e28da79f0328', 45, N'c942e73e-69f6-52b6-8148-48912844b381', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e06274ec-6ce1-555b-9004-ccc76837443f', 30, N'5bc1639d-826f-480d-9890-206fd9374269', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'49a7c15c-2b5b-5def-9732-837f2b9128a4', 30, N'bb9a9c34-0c71-4044-a1d0-0b168e7d3634', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e962afe9-3564-57aa-8479-4ed32ca8327d', 45, N'7c58d4a1-5241-4ebc-b198-7d3bd141d905', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 45, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5e1e005e-b523-593a-829f-0ac6d0679f7f', 40, N'90d255cc-6fb4-49d6-abb7-84033fb9a99f', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8f99b728-f681-57fc-9e60-6bb955017ae8', 30, NULL, NULL, NULL, 0)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'b18eaeb2-49cb-570e-96c9-7f6fbe289ad2', 40, N'b6a27471-a486-4ce3-8e61-4f48c3c695f8', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a76d2f7c-0981-5b9c-be9b-6a55cad5deca', 45, N'46b7ad5d-767d-4673-ad36-6237fd81b63a', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'312f005a-0cd6-5850-b4a7-b2c6a7753d2b', 30, N'f5dbf166-a3a3-406a-9f8a-4cc6e7f5035d', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'704bccd4-6111-5169-9a26-e42b3bafcb20', 30, N'2a20026b-e648-5d8d-bbc3-33da92bfd4a3', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'84f237e5-ec3b-5329-8b06-44d1d49e7b3b', 30, N'146c5578-72e6-4760-ad52-09af79cfb690', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e48ab0bb-f9c1-52b4-b5be-b346423aeb48', 40, N'088ab323-7429-45e5-b7e2-6900c999d260', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'9cd31967-5913-5d1f-bf7d-6bad8f4883b9', 40, N'8bb4f613-b60f-4a2e-b8d6-f4fe4e28b342', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'70956111-7c9f-50f4-ad87-1f31d1491b71', 35, N'8cb90193-e8be-4c7a-b318-cfefd061111b', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'63e41f56-8602-5066-af88-1b8b23984159', 40, N'2a3bd1f7-ad01-541c-bd1e-5c87ced66b25', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8f0e352a-d136-5ad9-8f19-3366a8a2d8cd', 45, N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', 24, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'daa4e882-95fb-58c7-a3f2-defc00550d9c', 30, N'ad3fb429-e500-436d-9b81-7c7c5b5236f4', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'ec686392-0047-523b-80dc-11c9d964ad97', 30, N'631ed5b0-b8f9-4494-96e4-ce317928a4f5', 58, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd125c64e-a101-51bf-9bcb-9ce187386a03', 30, N'92f41079-a570-432b-a84b-63e910fd3c24', 46, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f4ac54e7-aed9-50c7-956e-71d351682691', 30, N'19f414a8-1de7-4293-bdd3-ff12321dfa3a', 50, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e5614641-bc03-55a7-a74b-daacb2a96765', 30, N'53807878-9aef-4678-b37e-07c171af1111', 32, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5e4190c8-e693-5450-a036-22754b144880', 30, N'ed87c21a-1806-42eb-9c40-0ea4d77ce0e6', 42, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'629c5383-8f5c-5bce-ae1f-932653f41ba9', 30, N'19fb330f-1602-4df1-9641-614cc485ec6e', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'03e596aa-3ed1-5152-8120-1d51b7f5088f', 30, N'2293ec07-d053-40ab-981e-eb1e9d9ba309', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e448bbea-0435-5e68-931b-5194b018d28d', 35, N'b9928e37-904e-4bc3-af7b-c9106e936216', 40, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'726b3235-eca9-59c9-b24d-1493bf58ae1d', 45, N'fe87a1d4-b92f-470c-9925-a4208a247064', 42, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'f5dbf5d9-0646-546b-a7f6-fe0d30d8d309', 30, N'09dbb877-d9d6-454c-915f-de93f48efbc1', 44, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'd10dbef6-b6a6-5014-ac46-f81c8f0d01e1', 35, N'01742b0a-e507-4a4e-a6b6-41f50ad5c1f6', 36, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'37e34f7d-cab0-588f-a7c4-66f3be0c9534', 30, N'2f4219a9-fb3a-4a0b-bf3c-c9b748582083', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'60519d3d-a1b0-5796-9944-5d9dd5c37fba', 40, N'f1296fcc-6441-4f7b-b4eb-c5fd2acb0491', 34, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'dd1b5232-b3c6-58e0-af8c-631e7d5e0236', 35, N'ad3fb429-e500-436d-9b81-7c7c5b5236f4', 36, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'93f04f4b-861e-543b-be87-64910f2f367b', 35, N'4097a95e-f6a3-4954-bf10-85709ce51495', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'9312a95c-474c-5fa1-9762-540f04de6757', 35, N'92f41079-a570-432b-a84b-63e910fd3c24', 36, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'aeacc7e9-1389-5311-a672-c03004fa8bf8', 40, N'8430100d-d344-49c9-8296-12c679a87dd4', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c069509e-15a1-5a65-9e4d-225500de401c', 35, N'ed58b2c3-3090-4775-a6e4-f30e1e539fbb', 52, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c2562e83-2267-5e0e-9962-fac99f4f8081', 40, N'b5e9a9a0-75f7-4758-a84e-a67efb91f3c9', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'88f08288-3ef7-54fe-8744-78676496459c', 40, N'bee28886-d5c6-43d4-ad23-2b6e8664eb39', 46, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8c0ed398-25fe-50f9-83bc-9372b8747b99', 40, N'c30ec02b-ee93-4041-905d-966e8acd6b8a', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'6130aa8f-9420-5b01-8d82-afb273488019', 30, N'fdc5a6a2-7aa3-41c8-9524-bba7f6232520', 48, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'bcf060e9-2905-5207-8ddd-80488a018d67', 30, N'cff99e1c-202f-4f4f-b36c-3bc27366e532', 46, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'8f5534af-56a4-5f1f-95c7-ca9e029fc028', 30, N'b9928e37-904e-4bc3-af7b-c9106e936216', 44, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'93ae9445-81b5-5d36-a43b-6f55b178551f', 30, N'2293ec07-d053-40ab-981e-eb1e9d9ba309', 42, 4, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'4b13db0e-4618-5afa-a7f5-696ab04f3cf0', 30, N'631ed5b0-b8f9-4494-96e4-ce317928a4f5', 48, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'e847c544-bca7-59a1-9fc0-c991dd208d8d', 30, N'03a9c1d5-8a0a-4448-84c6-91af22006657', NULL, NULL, 1)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'7d605282-0e16-534d-a7fc-082605ec4241', 45, N'275da15a-d4d4-4a87-bd7c-e8a4f1bbc35a', 40, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'a47d1c4e-9e21-538b-bd85-1e2a5703d375', 40, N'd78a5eeb-50c3-418e-9f80-752808ce8902', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'7166ac4b-652c-5d51-84ba-bafb3e763b81', 40, N'69eb6bfa-337c-4c31-b6dd-2f8e86fd44e0', 24, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'c170d3c0-f36f-5a3d-a7d7-dd0f3194df67', 45, N'4e8c0003-89a3-474f-9727-f29db4e9b6ac', 34, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2df17eb2-a3e7-5273-8e9e-16b2ad64da04', 40, N'cdf3f59d-8e62-4c1a-bd36-215fb6194660', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'9f92d112-cc71-529f-9fa0-0d26c2112037', 35, N'92f41079-a570-432b-a84b-63e910fd3c24', 38, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'baaa0782-b1cc-5156-b7cc-264379c61b93', 35, N'66e9d10d-0efc-4e22-8248-3c29f3cba089', 28, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'5845d79a-2b7d-5396-baea-f0c8c6fc8181', 35, N'317c47a7-775a-4f2b-a6f4-56bae1d9c80a', 22, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'fded6928-663c-56a1-8efc-550a49bb3f22', 35, N'ad7435ed-b35b-4a56-9781-7d5039222e1c', 26, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'be79551d-da37-5fe6-9c46-a4dbe10ccb0b', 45, N'76e642a8-2a9a-5fdc-b5dc-42aaee79fc2c', 20, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'0b6806ab-e143-5602-af5e-94f357604bbb', 45, N'ab19f58d-2899-593c-8071-766b789d78d2', 30, 3, 2)
GO
INSERT [dbo].[WorkoutRoutines] ([WorkoutRoutineID], [Duration], [WorkoutID], [CaloriesBurned], [Sets], [RoutineType]) VALUES (N'2e8c4534-0805-5e0c-aa31-71fb0feb333f', 60, N'a8ee9f4a-c852-4217-ad66-a2f209595bd9', 22, 2, 2)
GO

-- ============================================================
-- WorkoutRoutineOnPlans
-- ============================================================
SET IDENTITY_INSERT [dbo].[WorkoutRoutineOnPlans] ON
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'f75976e4-5869-5234-84d0-082e911d0e45', 1)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 2)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 3)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 4)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 5)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'2ba3da2c-ca0a-5954-91e9-cdd74db61d24', 6)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 7)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'7c3d7d88-b3ae-5f9b-a0ec-234686c95039', 8)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 9)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'1ce6dab3-dc07-5fb2-bc97-eadbd0414246', 10)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 11)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'b1a46ab8-3603-5423-8e0b-467029a416a4', 12)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 13)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'cf269d46-3fb9-5cea-aa18-e13117761ce1', N'b13537f2-2fea-5ab6-bb29-d1e3a6418423', 14)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'f75976e4-5869-5234-84d0-082e911d0e45', 15)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 16)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 17)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 18)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 19)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'a8358d94-4635-592f-8bdd-30c9e7a1a77f', 20)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 21)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'e1647be3-898d-5e74-b270-5ae628a29d8d', 22)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 23)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'c24b9bec-cd69-5cec-9d7b-5741922ad0d0', 24)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 25)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'e651941a-24d9-5a44-86fd-920e08ea1e3a', 26)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 27)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'3aac377f-0d89-521a-b643-20bbb2aa445b', 28)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 29)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'43f77b6f-e6f3-5f42-ae72-4a1eccd4066b', 30)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 31)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'e928cc55-7849-5f60-a4b6-51c892ff1886', N'951521dc-4476-539d-9be4-343a125f38c4', 32)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'f75976e4-5869-5234-84d0-082e911d0e45', 33)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 34)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 35)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 36)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 37)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'5b0b68ad-894e-54af-bda3-64278b281a6f', 38)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 39)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'583b3aa3-19c6-5ede-87e1-5cd8522e031e', 40)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 41)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'bb503cf6-6ae5-5883-a21f-77c71d9e4022', 42)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 43)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'6cb581ca-df7e-58b8-8d4c-cef2fbb81232', 44)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 45)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'1a1fca29-5563-5bdb-a8e9-2b8553b53ffa', 46)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 47)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd1628a57-13a8-5d4f-83ed-285c7deb1b56', N'b981e34b-d197-586b-b6b5-694dec8de061', 48)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'f75976e4-5869-5234-84d0-082e911d0e45', 49)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 50)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 51)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 52)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 53)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'1e085b0c-ca67-5748-8810-016bf64b2626', 54)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 55)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'fced872b-b393-5e43-9f91-b0cd272d46e7', 56)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 57)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'3aac377f-0d89-521a-b643-20bbb2aa445b', 58)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 59)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'4145a740-8561-5d0d-b7d8-942d3998771c', 60)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 61)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'b1a46ab8-3603-5423-8e0b-467029a416a4', 62)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 63)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'a9ce4b4c-070f-5d0b-b122-0be14bff3f8d', 64)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 65)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'64abb659-2cc5-55fc-aa2e-2f0d143aba64', N'94c36f31-2d6a-595d-b427-7b42620f0f4e', 66)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'f75976e4-5869-5234-84d0-082e911d0e45', 67)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 68)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 69)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 70)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 71)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'd0c9ab57-2b39-566c-99f1-b72d56aff565', 72)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 73)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'c67f37b2-5a4a-58f0-bd77-02bb506fa941', 74)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 75)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'68cd0ee0-3b02-5202-9b89-0c42adbd5fcc', 76)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 77)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'1a1fca29-5563-5bdb-a8e9-2b8553b53ffa', 78)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 79)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'a13ee1a7-70f9-5120-acdf-9db2b67a1ae6', 80)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 81)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'afc9b6b6-1700-5da6-a9a0-751c882f94ad', N'e21151ac-6692-50ff-9dd8-142660ee0a21', 82)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'f75976e4-5869-5234-84d0-082e911d0e45', 83)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 84)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 85)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 86)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 87)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'99082683-e54d-592d-89e5-c7331befa42f', 88)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 89)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'e955b7d1-1b0c-5fbd-b7de-25e848caa064', 90)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 91)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'1ce6dab3-dc07-5fb2-bc97-eadbd0414246', 92)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 93)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'e36d5c96-4617-57b3-bdef-98507916068a', 94)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 95)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'34295371-2ca0-5025-a5ee-75158506e802', N'dc2faa64-3420-5cc4-9fb1-b55a2ceea760', 96)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'f75976e4-5869-5234-84d0-082e911d0e45', 97)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 98)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 99)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 100)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 101)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'a8358d94-4635-592f-8bdd-30c9e7a1a77f', 102)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 103)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'e1647be3-898d-5e74-b270-5ae628a29d8d', 104)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 105)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'c24b9bec-cd69-5cec-9d7b-5741922ad0d0', 106)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 107)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'e651941a-24d9-5a44-86fd-920e08ea1e3a', 108)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 109)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'3aac377f-0d89-521a-b643-20bbb2aa445b', 110)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 111)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'43f77b6f-e6f3-5f42-ae72-4a1eccd4066b', 112)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 113)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b', N'951521dc-4476-539d-9be4-343a125f38c4', 114)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'f75976e4-5869-5234-84d0-082e911d0e45', 115)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 116)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 117)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 118)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 119)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'c3fe8293-21fb-5e14-be32-a8d3907eb5dd', 120)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 121)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'5a6c4646-a5ba-538d-b32f-9142fc1209c9', 122)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 123)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'5ffde75d-5473-5a35-af74-88ef2a086549', 124)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 125)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'c332abd1-4737-5f7e-abe9-91925a15ada4', 126)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 127)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'99058a62-0ed8-5c5a-90c2-026eedadc21e', 128)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 129)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd3aa70b8-6168-5631-b482-19836f9c373a', N'b981e34b-d197-586b-b6b5-694dec8de061', 130)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'f75976e4-5869-5234-84d0-082e911d0e45', 131)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 132)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 133)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 134)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 135)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'187cf304-d11f-570f-b741-fb12f4e9f01d', 136)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 137)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'fced872b-b393-5e43-9f91-b0cd272d46e7', 138)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 139)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'f906f630-d06e-5aeb-bfd3-843962f6f316', 140)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 141)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'420513ed-029d-5047-879f-147bf1e8ce89', 142)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 143)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'c24b9bec-cd69-5cec-9d7b-5741922ad0d0', 144)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 145)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91', N'94c36f31-2d6a-595d-b427-7b42620f0f4e', 146)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'f75976e4-5869-5234-84d0-082e911d0e45', 147)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 148)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'dcd2b6ad-f88f-5908-9d46-3506fa80df70', 149)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'569ae2e9-9b9a-5cc0-bfb3-826d2ceb6a5f', 150)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 151)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'd0c9ab57-2b39-566c-99f1-b72d56aff565', 152)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 153)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'c67f37b2-5a4a-58f0-bd77-02bb506fa941', 154)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 155)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'68cd0ee0-3b02-5202-9b89-0c42adbd5fcc', 156)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 157)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'52322d79-b158-5e6f-a69e-47914fc3eaa8', 158)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 159)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'd6d9d73c-8773-58da-a823-e28da79f0328', 160)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'50eb9c9d-5841-5c67-9b4d-b2ded28ca4e8', 161)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd07613ee-c222-54e8-aede-f83b56b9f33d', N'e21151ac-6692-50ff-9dd8-142660ee0a21', 162)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'e06274ec-6ce1-555b-9004-ccc76837443f', 163)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'49a7c15c-2b5b-5def-9732-837f2b9128a4', 164)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'e962afe9-3564-57aa-8479-4ed32ca8327d', 165)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 166)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'5e1e005e-b523-593a-829f-0ac6d0679f7f', 167)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 168)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'b18eaeb2-49cb-570e-96c9-7f6fbe289ad2', 169)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 170)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'a76d2f7c-0981-5b9c-be9b-6a55cad5deca', 171)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 172)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7', N'312f005a-0cd6-5850-b4a7-b2c6a7753d2b', 173)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'704bccd4-6111-5169-9a26-e42b3bafcb20', 174)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'84f237e5-ec3b-5329-8b06-44d1d49e7b3b', 175)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'e48ab0bb-f9c1-52b4-b5be-b346423aeb48', 176)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 177)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'9cd31967-5913-5d1f-bf7d-6bad8f4883b9', 178)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 179)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'70956111-7c9f-50f4-ad87-1f31d1491b71', 180)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 181)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'63e41f56-8602-5066-af88-1b8b23984159', 182)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 183)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4bb5db1a-ea52-556a-b4af-891c10a008c3', N'8f0e352a-d136-5ad9-8f19-3366a8a2d8cd', 184)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'e06274ec-6ce1-555b-9004-ccc76837443f', 185)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'daa4e882-95fb-58c7-a3f2-defc00550d9c', 186)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'ec686392-0047-523b-80dc-11c9d964ad97', 187)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 188)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'd125c64e-a101-51bf-9bcb-9ce187386a03', 189)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 190)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'f4ac54e7-aed9-50c7-956e-71d351682691', 191)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 192)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'e5614641-bc03-55a7-a74b-daacb2a96765', 193)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 194)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'3ec2d935-f599-53e9-8a78-aa731c9aff19', N'5e4190c8-e693-5450-a036-22754b144880', 195)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'629c5383-8f5c-5bce-ae1f-932653f41ba9', 196)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 197)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'03e596aa-3ed1-5152-8120-1d51b7f5088f', 198)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 199)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'e448bbea-0435-5e68-931b-5194b018d28d', 200)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 201)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'726b3235-eca9-59c9-b24d-1493bf58ae1d', 202)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 203)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'f5dbf5d9-0646-546b-a7f6-fe0d30d8d309', 204)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 205)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36', N'd10dbef6-b6a6-5014-ac46-f81c8f0d01e1', 206)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'e06274ec-6ce1-555b-9004-ccc76837443f', 207)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'37e34f7d-cab0-588f-a7c4-66f3be0c9534', 208)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'60519d3d-a1b0-5796-9944-5d9dd5c37fba', 209)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 210)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'dd1b5232-b3c6-58e0-af8c-631e7d5e0236', 211)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 212)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'93f04f4b-861e-543b-be87-64910f2f367b', 213)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 214)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'4f23856f-1436-5216-ae95-1a250940745d', N'9312a95c-474c-5fa1-9762-540f04de6757', 215)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'84f237e5-ec3b-5329-8b06-44d1d49e7b3b', 216)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'49a7c15c-2b5b-5def-9732-837f2b9128a4', 217)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'aeacc7e9-1389-5311-a672-c03004fa8bf8', 218)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 219)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'c069509e-15a1-5a65-9e4d-225500de401c', 220)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 221)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'c2562e83-2267-5e0e-9962-fac99f4f8081', 222)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 223)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'88f08288-3ef7-54fe-8744-78676496459c', 224)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 225)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'd8d3ebfa-ef47-5e3c-879e-283f0775f746', N'8c0ed398-25fe-50f9-83bc-9372b8747b99', 226)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'f75976e4-5869-5234-84d0-082e911d0e45', 227)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'e06274ec-6ce1-555b-9004-ccc76837443f', 228)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'6130aa8f-9420-5b01-8d82-afb273488019', 229)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 230)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'bcf060e9-2905-5207-8ddd-80488a018d67', 231)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 232)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'8f5534af-56a4-5f1f-95c7-ca9e029fc028', 233)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 234)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'93ae9445-81b5-5d36-a43b-6f55b178551f', 235)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 236)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'c0bad933-5ecc-553a-8807-3a53040c89d8', N'4b13db0e-4618-5afa-a7f5-696ab04f3cf0', 237)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'e847c544-bca7-59a1-9fc0-c991dd208d8d', 238)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'704bccd4-6111-5169-9a26-e42b3bafcb20', 239)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'7d605282-0e16-534d-a7fc-082605ec4241', 240)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 241)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'a47d1c4e-9e21-538b-bd85-1e2a5703d375', 242)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 243)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'7166ac4b-652c-5d51-84ba-bafb3e763b81', 244)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 245)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'c170d3c0-f36f-5a3d-a7d7-dd0f3194df67', 246)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 247)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059', N'2df17eb2-a3e7-5273-8e9e-16b2ad64da04', 248)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'e06274ec-6ce1-555b-9004-ccc76837443f', 249)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'704bccd4-6111-5169-9a26-e42b3bafcb20', 250)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'9f92d112-cc71-529f-9fa0-0d26c2112037', 251)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 252)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'baaa0782-b1cc-5156-b7cc-264379c61b93', 253)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 254)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'dd1b5232-b3c6-58e0-af8c-631e7d5e0236', 255)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 256)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'5845d79a-2b7d-5396-baea-f0c8c6fc8181', 257)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'8f99b728-f681-57fc-9e60-6bb955017ae8', 258)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'91d9631f-0612-50a8-9fee-082d319fbc3b', N'fded6928-663c-56a1-8efc-550a49bb3f22', 259)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'b7f930a5-777c-5edb-a68a-cfb03e8bfb40', 260)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'704bccd4-6111-5169-9a26-e42b3bafcb20', 261)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'e651941a-24d9-5a44-86fd-920e08ea1e3a', 262)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 263)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'be79551d-da37-5fe6-9c46-a4dbe10ccb0b', 264)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 265)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'0b6806ab-e143-5602-af5e-94f357604bbb', 266)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'8778ea48-2fa8-5bc8-aa5e-3fa4dc91b99b', 267)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'e21151ac-6692-50ff-9dd8-142660ee0a21', 268)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'862662ce-7cda-5ffd-9c2f-660926cfd3a6', 269)
GO
INSERT [dbo].[WorkoutRoutineOnPlans] ([WorkoutPlanID], [WorkoutRoutineID], [WorkoutRoutineOnPlanID]) VALUES (N'017cd101-d155-50fa-b4b0-751375bf1a15', N'2e8c4534-0805-5e0c-aa31-71fb0feb333f', 270)
GO
SET IDENTITY_INSERT [dbo].[WorkoutRoutineOnPlans] OFF
GO

-- ============================================================
-- CoachPreferredWorkoutPlans (6-14 per coach)
-- ============================================================
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'0c371955-c539-50d5-be02-58757d4f5def', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'd7d0d5ab-86f2-51cf-ad87-9e9aa782ff13', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'c667c9af-5f58-5872-9ddd-31cc4b80198d', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'083c9fc2-9a50-5c7e-9c49-7a93341484a4', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'82348674-c459-59e9-97e2-67abe08c25ea', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ed3942aa-0e20-5e35-8c56-ffd8abcc8bea', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'db699fb9-1433-5b5b-ab68-ad19b45675e2', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'25c2cc9b-f51d-5321-b71e-3aa3789cfdc8', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'f9142c52-76c8-5f36-9460-4dcd50587e70', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'8c71b35e-5b98-5685-ae15-c891e5b0cd78', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'cb434b02-f575-5e0a-818c-0d1cca32df1d', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'ec530c87-ff24-5327-a869-d1f470280df6', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'c5fbbbbb-4f5e-542b-9f11-bc8229b95f36')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'082388b5-8e29-549b-94b1-f2e48754c29f', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'5c344a51-f3ba-5b32-b2cc-8997a83aa5c7')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'bbe3e3f4-8863-500f-a9b6-3868c3df81fa', N'1c55783f-5a9a-5b22-ac7a-4e9c9816ba91')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'cf269d46-3fb9-5cea-aa18-e13117761ce1')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'd1628a57-13a8-5d4f-83ed-285c7deb1b56')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'91d9631f-0612-50a8-9fee-082d319fbc3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'34295371-2ca0-5025-a5ee-75158506e802')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'7ef71e1f-eca1-5f4b-b8ee-282a3a597210', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'f9cc83a6-a893-54bf-84d3-7bc786fe2c3b')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'9d0ef576-e5be-5b58-bbe9-5ad45dd3a059')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'afc9b6b6-1700-5da6-a9a0-751c882f94ad')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'd8d3ebfa-ef47-5e3c-879e-283f0775f746')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'd3aa70b8-6168-5631-b482-19836f9c373a')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'3ec2d935-f599-53e9-8a78-aa731c9aff19')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'c0bad933-5ecc-553a-8807-3a53040c89d8')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'4f23856f-1436-5216-ae95-1a250940745d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'017cd101-d155-50fa-b4b0-751375bf1a15')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'64abb659-2cc5-55fc-aa2e-2f0d143aba64')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'e928cc55-7849-5f60-a4b6-51c892ff1886')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'd07613ee-c222-54e8-aede-f83b56b9f33d')
GO
INSERT [dbo].[CoachPreferredWorkoutPlans] ([CoachID], [WorkoutPlanID]) VALUES (N'5978d567-d2fe-56c6-8175-49e7e71d1a7b', N'4bb5db1a-ea52-556a-b4af-891c10a008c3')
GO
