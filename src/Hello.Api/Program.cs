using System;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Hosting;

WebApplicationBuilder builder = WebApplication.CreateBuilder(args);

// No extra services for this Hello World

WebApplication app = builder.Build();

// Root endpoint: plain text "hello world"
app.MapGet("/", () => Results.Text("hello world", "text/plain"));

// Health check endpoint
app.MapGet("/healthz", () => Results.Json(new { status = "ok", timeUtc = DateTime.UtcNow }));

app.Run();