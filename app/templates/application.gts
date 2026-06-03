import { pageTitle } from 'ember-page-title';
import { LinkTo } from '@ember/routing';

<template>
  {{pageTitle "EmberViteHmrRepro"}}

  {{! Repro steps: Equipment -> Project -> Equipment.
      The assertion fires on the SECOND visit to Equipment. }}
  <nav>
    <LinkTo @route="index">Home</LinkTo>
    |
    <LinkTo @route="equipment">Equipment</LinkTo>
    |
    <LinkTo @route="project">Project</LinkTo>
  </nav>

  <hr />

  {{outlet}}
</template>
