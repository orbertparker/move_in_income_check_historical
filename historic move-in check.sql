use cha_milo_entities

SELECT DISTINCT
YEAR([Certification].[EffectiveDate]) AS 'MoveInYear',
[FamilyMember].[Name],

	CASE
		WHEN [Certification].[NumberInFamily] = '0' THEN '1'
		ELSE [Certification].[NumberInFamily]
	END AS 'FamilySize',

[Unit].[IDofUnit],

   CASE 
      WHEN [Unit].[IDofUnit] BETWEEN '120601' and '120800' THEN 'Cromwell'
      WHEN [Unit].[IDofUnit] BETWEEN '290001' and '290275' THEN 'Villages'
      WHEN [Unit].[IDofUnit] BETWEEN '320001' and '320057' THEN 'Oaks at Camden'
      WHEN [Unit].[IDofUnit] BETWEEN '350001' and '350048' THEN 'Maple Hills'
      WHEN [Unit].[ProgramCode] in ('LIPH') 
           AND [Unit].[AmpName] in ('Boynton','Cromwell','College Hill','Emma Wheeler',
                               'Fairmount','Mary Walker Towers','East Lake','Gateway',
                               'Emerald Villages','Mary Walker','Dogwood Apartments',
                               'Greenwood Terrace, LLC.')  
         THEN [Unit].[AmpName]
      ELSE 'Pennrose' 
   END AS 'Location',

[Certification].[ActionType],
[Certification].[AdjustedIncome], 
[Certification].[TotalFamilyIncome],

	CASE
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '15300' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '15300' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '17450' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '21720' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '26200' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '30680' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '35160' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '39640' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '44120' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '15000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '15000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '17420' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '21960' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '26500' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '31040' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '35580' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '40120' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '44660' THEN 'Over'	
	
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '15800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '15800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '18310' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '23030' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '27750' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '32470' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '37190' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '41910' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '46630' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '15800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '15800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '18310' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '23030' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '27750' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '32470' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '37190' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '41910' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '46630' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '18400' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '18400' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '21000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '25820' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '31200' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '36580' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '41960' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '47340' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '52720' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '20100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '20100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '22950' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '26650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '32150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '37650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '43150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '48650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '54150' THEN 'Over'
	ELSE 'Under' END AS '30%',

	CASE
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '30540' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '30540' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '34860' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '39240' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '43560' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '47100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '50580' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '54060' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '57540' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '30540' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '30540' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '34860' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '39240' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '43560' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '47100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '50580' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '54060' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '57540' THEN 'Over'	
	
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '31620' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '31620' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '36120' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '40620' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '45120' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '48780' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '52380' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '55980' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '59580' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '33480' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '33480' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '38220' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '43020' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '47760' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '51600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '55440' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '59280' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '63060' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '36780' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '36780' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '42000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '47280' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '52500' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '56700' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '60900' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '65100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '69300' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '40140' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '40140' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '45840' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '51600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '57300' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '61920' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '66480' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '71100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '75660' THEN 'Over'
	ELSE 'Under' END AS '60%',

	CASE
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '40700' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '40700' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '46500' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '52300' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '58100' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '62750' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '67400' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '72050' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2020' AND [Certification].[TotalFamilyIncome] > '76700' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '39950' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '39950' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '45650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '51350' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '57050' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '61650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '66200' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '70750' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2021' AND [Certification].[TotalFamilyIncome] > '75350' THEN 'Over'	
	
		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '42150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '42150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '48150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '54150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '60150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '65000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '69800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '74600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2022' AND [Certification].[TotalFamilyIncome] > '79400' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '44600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '44600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '51000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '57350' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '63700' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '68800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '73900' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '79000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2023' AND [Certification].[TotalFamilyIncome] > '84100' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '49000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '49000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '56000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '63000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '70000' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '75600' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '81200' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '86800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2024' AND [Certification].[TotalFamilyIncome] > '92400' THEN 'Over'

		WHEN [Certification].[NumberInFamily] = '0' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '53500' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '1' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '53500' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '2' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '61150' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '3' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '68800' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '4' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '76400' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '5' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '82550' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '6' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '88650' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '7' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '94750' THEN 'Over'
		WHEN [Certification].[NumberInFamily] = '8' AND YEAR([Certification].[EffectiveDate]) = '2025' AND [Certification].[TotalFamilyIncome] > '100850' THEN 'Over'
	ELSE 'Under' END AS '80%'

FROM Certification
LEFT JOIN FamilyMember on [Certification].[fkFamily] = [FamilyMember].[fkFamily]
LEFT JOIN CurrentUnitFamily on [CurrentUnitFamily].[fkFamily] = [Certification].[fkFamily]
LEFT JOIN Unit on [Unit].[UnitID] = [Certification].[fkUnit]

WHERE [Unit].[IDofUnit] IS NOT NULL
and [Certification].[ActionType] IN ('Move-In','New Admission','Initial Certification')
and [FamilyMember].[IsHeadOfHouse] = '1'
and YEAR([Certification].[EffectiveDate]) >= '2020'
ORDER BY YEAR([Certification].[EffectiveDate]) DESC