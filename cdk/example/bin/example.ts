#!/usr/bin/env node
import * as cdk from 'aws-cdk-lib/core';
import { ExampleStack } from '../lib/example-stack';

const app = new cdk.App();
new ExampleStack(app, 'ExampleStack');
