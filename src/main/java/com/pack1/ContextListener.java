package com.pack1;

import javax.servlet.ServletContextAttributeEvent;
import javax.servlet.ServletContextAttributeListener;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

//@WebListener
public class ContextListener implements ServletContextListener, ServletContextAttributeListener
{
	@Override
	public void contextInitialized(ServletContextEvent sce) 
	{
		System.out.println("Contect Object Created..");
		System.out.println("Application Deployed into :"+sce.getServletContext().getServerInfo());
	}
	
	@Override
	public void contextDestroyed(ServletContextEvent sce) 
	{
		
		System.out.println("Context object Destroyed");
	}
	
	@Override
	public void attributeAdded(ServletContextAttributeEvent scae) 
	{
		System.out.println("Attribute added to the context Object : ==>"+scae.getName());
	}
	
	@Override
	public void attributeRemoved(ServletContextAttributeEvent scae)
	{
		System.out.println("Attribute Removed from the Contect Object");
	}
	
	
}
