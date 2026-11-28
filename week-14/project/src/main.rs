use std::io;
use std::io::{Read, Write};
use std::fs::File;

fn read_dbase(){
    let mut file = std::fs::File::open("globacom_dbase.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}

fn read_customer(){
    let mut file = std::fs::File::open("customer_tb.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}
fn read_staff(){
    let mut file = std::fs::File::open("staff_tb.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}
fn read_project(){
    let mut file = std::fs::File::open("project_tb.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}
fn read_dept(){
    let mut file = std::fs::File::open("deptartment_tb.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}
fn read_dplan(){
    let mut file = std::fs::File::open("dataplan.sql").unwrap();
    let mut contents = String::new();
    file.read_to_string(&mut contents).unwrap();
    print!("{}", contents);
}

fn main() {

    println!("====================================");
    println!("       GLOBACOM DATABASE SYSTEM     ");
    println!("====================================");

    println!("\nWHO ARE YOU?");
    println!("1. Administrator");
    println!("2. Project Manager");
    println!("3. Employee");
    println!("4. Customer");
    println!("5. Vendor");

    print!("\nEnter your choice: ");
    
    let mut choice = String::new();
    io::stdout().flush().unwrap();

    io::stdin()
        .read_line(&mut choice)
        .expect("Failed to read input");

    match choice.trim() {

        // Administrator has access to all files
        "1" => {

            println!("\nADMINISTRATOR ACCESS GRANTED");

            read_dbase();
            read_staff();
            read_project();
            read_dept();
            read_customer();
            read_dplan();
        }

        // Project Manager
        "2" => {

            println!("\nPROJECT MANAGER ACCESS GRANTED");

            read_project();
        }

        // Employee
        "3" => {

            println!("\nEMPLOYEE ACCESS GRANTED");

            read_staff();
        }

        // Customer
        "4" => {

            println!("\nCUSTOMER ACCESS GRANTED");

            read_customer();
        }

        // Vendor
        "5" => {

            println!("\nVENDOR ACCESS GRANTED");

            read_dplan();
        }

        _ => {

            println!("\nInvalid choice!");
            println!("Please select a number between 1 and 5.");
        }
    }

    
}
