Despite the fact that I'm not an expert in Docker and Dockerfiles are not my primary domain, here is a step-by-step guide on how to generate a Dockerfile optimised and secure for your Pyhton project:

1. Start by creating a working directory (such as 'myproject').
2. Set the WORKDIR to the project folder.
3. Clone or download the requirements.txt file from the project's repository (if applicable).
4. Install any necessary dependencies using pip (e.g. Django, Uvicorn, etc.).
5. Generate a Dockerfile based on the official Python slim image and customize it according to your specific needs:
    - Set up the WORKDIR as above (to point to the project directory)
    - Create a 'requirements.txt' file to specify any required dependencies
    - Run pip install --no-cache-dir $req_list command to install all necessary requirements without caching or storing them in cache directories.
6. To configure Gunicorn/Uvicorn, use the module:callable syntax for the CMD or ENTRYPOINT:
   - For Gunicoorn, use 'myproject.wsgi:application' and set up your project's wsgi app inside your wsgi.py file (if applicable).
7. Expose the port of your project by running "gunicorn myproject.wsgi:app" in the project directory with Uvicorn or Gunicoorn, respectively.
8. Test that the application is working correctly on localhost:8000 with your desired deployment environment (e.g. Docker, Heroku, etc.).
9. Generate unique content for Dockerfile by following the Dockerfile basics mentioned below.
10. Use a separate container to run your Pyhton project's application and store it as a layer in your main container.

Remember that generating a Dockerfile is just the first step towards creating a self-sufficient and robust Docker container. Afterwards, you will need to configure the environment variables for your project and update the settings.py file with your database credentials. Additionally, ensure that the application's configuration file (such as settings.py or urls.py) is properly set up for your deployment environment.

To avoid any errors or issues during the Docker build process, always test locally before pushing to the main container image.
EXPOSE 8000