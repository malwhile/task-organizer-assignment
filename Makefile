test: package.json task-organizer.lisp
	docker build . -t localhost/taskorganizer-assignment
	docker run -it localhost/taskorganizer-assignment

clean:
	docker ps -a -q --filter ancestor=localhost/taskorganizer-assignment | xargs docker rm -f
	docker image rm localhost/taskorganizer-assignment:latest
