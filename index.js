//import express --downloaded using npm install express
const express = require("express");
//create app instance --represent our server/api

//import mysql
const mysql=require("mysql2");

//sql connection pool
const pool=mysql.createPool({
host: process.env.host,
user: process.env.user,
password: process.env.password,
database: process.env.database,
waitForConnections: true,
connectionLimit: 10,
queueLimit:0
});

const api = express();
const port = 3000;
api.use(express.json());

// GET endpoint
api.get('/Employees', async (req, res) => {
  const [rows] = await pool.promise().query('select * from Employees');
  const result = rows.map(row => ({
    ful_name: row.full_name,
    email: row.email,
    age: row.age,
    address:row.address
  }));
  res.json(result);
  //console.log(result);
}) 

//Post Endpoint
api.post('/Employees', async (req, res) => {
  const json = req.body;
  await pool.promise()
    .query('insert into Employees (full_name, email, age,address) values (?, ?, ?,?)', [json.name, json.email, json.age,json.address]);
  res.status(201).send();
})

//PUT Endpoint
api.put('/Employees/:id', async (req, res) => {
  const json = req.body;
  const id = req.params.id;
  await pool.promise()
    .query('update Employees set full_name = ?, email = ?, age = ? address ? where id = ?', [json.full_name, json.email, json.age,json.address, id])
  res.status(204).send();  
}) 




api.listen(port, () => {
  console.log(`Listening on port ${port}`);
})

