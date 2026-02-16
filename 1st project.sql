SELECT TOP (1000) [UniqueID ]
      ,[ParcelID]
      ,[LandUse]
      ,[PropertyAddress]
      ,[SaleDate]
      ,[SalePrice]
      ,[LegalReference]
      ,[SoldAsVacant]
      ,[OwnerName]
      ,[OwnerAddress]
      ,[Acreage]
      ,[TaxDistrict]
      ,[LandValue]
      ,[BuildingValue]
      ,[TotalValue]
      ,[YearBuilt]
      ,[Bedrooms]
      ,[FullBath]
      ,[HalfBath]
  FROM [practicedb].[dbo].[NashvilleHouseing]



  select *
  from NashvilleHouseing

  select SaleDate
  from NashvilleHouseing;

  update NashvilleHouseing
  set SaleDate = CAST(SaleDate as date);

  -- populate adress data
  select*
  from NashvilleHouseing
  order by ParcelID



  select a.ParcelID,a.PropertyAddress,b.ParcelID,b.PropertyAddress, ISNULL(a.PropertyAddress,b.PropertyAddress)
  from NashvilleHouseing a
  join NashvilleHouseing b
      on a.ParcelID = b.ParcelID
      and a.[UniqueID ] <> b.[UniqueID ]
where a.PropertyAddress is null


update a
set PropertyAddress =  ISNULL(a.PropertyAddress,b.PropertyAddress)
from NashvilleHouseing a
  join NashvilleHouseing b
      on a.ParcelID = b.ParcelID
      and a.[UniqueID ] <> b.[UniqueID ]
where a.PropertyAddress is null



--Breaking out Address into Individual columns(Address,City,state)

  select PropertyAddress
  from NashvilleHouseing

  select 
  SUBSTRING(PropertyAddress, 1, CHARINDEX(',',PropertyAddress) -1) as address
  ,SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress) +1,LEN(PropertyAddress)) as address
  from NashvilleHouseing

Alter table NashvilleHouseing
add propertysplitaddress varchar(225)

update NashvilleHouseing
set propertysplitaddress =  SUBSTRING(PropertyAddress, 1, CHARINDEX(',',PropertyAddress) -1)


Alter table NashvilleHouseing
add propertysplitcity varchar(225)

update NashvilleHouseing
set propertysplitcity = SUBSTRING(PropertyAddress,CHARINDEX(',',PropertyAddress) +1,LEN(PropertyAddress)) 


select * 
from NashvilleHouseing

-- changing owner address

select OwnerAddress
from NashvilleHouseing 





Alter table NashvilleHouseing
add village varchar(225)


Alter table NashvilleHouseing
add dist varchar(225)


Alter table NashvilleHouseing
add city varchar(225)


select
   PARSENAME(REPLACE(OwnerAddress, ',', '.') , 3) as city
   ,PARSENAME(REPLACE(OwnerAddress, ',', '.') , 2) as dist
   ,PARSENAME(REPLACE(OwnerAddress, ',', '.') , 1) as village
from NashvilleHouseing;

update NashvilleHouseing
set city = PARSENAME(REPLACE(OwnerAddress, ',', '.') , 3)

update NashvilleHouseing
set village =  PARSENAME(REPLACE(OwnerAddress, ',', '.') , 1)


update NashvilleHouseing
set dist =   PARSENAME(REPLACE(OwnerAddress, ',', '.') , 2)


-- changeing Y and N in "sold as vacant" field

select Distinct (SoldAsVacant),COUNT(SoldAsVacant)
from NashvilleHouseing
group by SoldAsVacant
order by 2


select SoldAsVacant
, case when SoldAsVacant = 'Y' then 'Yes'
       when SoldAsVacant = 'N' then 'No'
       else SoldAsVacant
       end
from NashvilleHouseing

update NashvilleHouseing
    set SoldAsVacant = case when SoldAsVacant = 'Y' then 'Yes'
       when SoldAsVacant = 'N' then 'No'
       else SoldAsVacant
       end


--remove duplicates
with RowNumCTE AS(
select *,
  row_number() over (
  partition by parcelID,
               propertyAddress,
               Saleprice,
               SaleDate,
               LegalReference
               order by
                  uniqueID
                  ) row_num

from NashvilleHouseing
--order by parcelID
)
select*
from RowNumCTE
Where row_num > 1
--order by PropertyAddress

--delete unused columns

select * 
from NashvilleHouseing

alter table NashvilleHouseing
drop column OwnerAddress,TaxDistrict,propertyAddress

alter table NashvilleHouseing
drop column Saledate
