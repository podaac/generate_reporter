FROM public.ecr.aws/lambda/python:3.12

RUN dnf update -y --releasever=latest && \
    dnf install -y --releasever=latest tcsh perl && \
    dnf clean all && \
    rm -rf /var/cache/dnf && \
    rm -f /usr/local/bin/aws-lambda-rie

COPY requirements.txt .
RUN pip3 install --no-cache-dir -r requirements.txt --target "${LAMBDA_TASK_ROOT}"

COPY ./reporter/* ${LAMBDA_TASK_ROOT}/

LABEL version="0.1" \
    description="Containerized Generate: Reporter"
CMD [ "reporter.event_handler" ]