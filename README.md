# Case Study: Cyclistic Bike Share Analysis
--- 
# Overview

This Capstone Project for Google Data Analytics Professional Certificate on Coursera. I will be following the Data Analysis Process to complete this case study.

# Introduction

In 2016, Cyclistic launched a successful bike-share offering. Since then, the program has grown
to a fleet of 5,824 bicycles that are geotracked and locked into a network of 692 stations across
Chicago. The bikes can be unlocked from one station and returned to any other station in the
system anytime. Cyclistic sets itself apart by also offering reclining bikes, hand
tricycles, and cargo bikes, making bike-share more inclusive to people with disabilities
and riders who can’t use a standard two-wheeled bike. 

Until now, Cyclistic’s marketing strategy relied on building general awareness and appealing to
broad consumer segments. One approach that helped make these things possible was the
exibility of its pricing plans: single-ride passes, full-day passes, and annual memberships.
Customers who purchase single-ride or full-day passes are referred to as casual riders.
Customers who purchase annual memberships are Cyclistic members.

Cyclistic’s finance analysts have concluded that annual members are much more protable
than casual riders, and the director of marketing believes the company’s future success
depends on maximizing the number of annual memberships. Our team wants to
understand how casual riders and annual members use Cyclistic bikes differently. From these
insights, we'll design a new marketing strategy to convert casual riders into annual
members. Cyclistic executives must approve our recommendations, so they must be
backed up with compelling data insights and professional data visualizations.

### Key Stakeholders
- Cyclistic - the company
- Lily Moreno - Director of Marketing & our manager
- Cyclistic Marketing Analytics Team
- Cyclistic Executive Team

## Ask

**Business Task:** Discover insights that can help inform Cyclistic’s marketing strategies to turn casual riders into annual members.

Three questions will guide the future marketing program:
1. How do annual members and casual riders use Cyclistic bikes dierently?
2. Why would casual riders buy Cyclistic annual memberships?
3. How can Cyclistic use digital media to inuence casual riders to become members?

## Prepare

The data is from [divy-tripdata](https://divvy-tripdata.s3.amazonaws.com/index.html)
which is has been made available by Motivate International Inc. under this [license(https://divvybikes.com/data-license-agreement)].

The tools I'll be using are SQL on Postico for cleaning and analysis and Tableau for data visualization.

## Process
Here are the queries and steps we took:
- [Ask and Prepare](ask_and_process.sql)
- [Process and Analyze](prepare_and_analyze.sql)

We imported the data and did gerneal queries to verify data integrity and then check for nulls. The time range of the data
is from January 2025 to September 2025, so about 3 quarters of the year.
We started with about 6 million rows of data but then ended with about 2.9 million as we dropped any rows with NULL data.
We then added new rows: 
*time and date were originally together as a datetime but we wanted to separate them*
- start_date
- end_date
- start_time
- end_time
- total_minutes: the ride length in minutes
- day_name: the day of the week
- day_period: time of day

## Analyze & Share
![alt text](rider_distribution.png)

![alt text](avg_ride_length.png)

![alt text](total_rides_over_time.png)

![alt text](popular_day_of_week.png)

## Act
> Review of Business Task: Discover insights that can help inform Cyclistic’s marketing strategies to turn casual riders into annual members.
> Guiding Questions:
> 1. How do annual members and casual riders use Cyclistic bikes differently?
> 2. Why would casual riders buy Cyclistic annual memberships? 
> 3. How can Cyclistic use digital media to influence casual riders to become members?

### Our conclusions and next steps for Cyclistic:
1. **Specialized passes:**
    - Seasonal
    - Monthly
    - Weekend
2. **Membership tiers:**
    - Lower tier: Discounted prices
    - Higher tier: Point system
3. **Digital Media & Marketing:**
    - Push out emails and ads before seasonal passes are active
    - Utilize Social Media to build a stronger online presence 
    - Post regularly of clients’ success
    - Partner with influencers
    - Engage with online cycling community

