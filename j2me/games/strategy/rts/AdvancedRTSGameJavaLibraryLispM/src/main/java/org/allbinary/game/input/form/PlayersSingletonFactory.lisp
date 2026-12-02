;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.input.form

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PlayersSingletonFactory (JObject)
  ())

(defvar PlayersSingletonFactory.jcell_total :jnone)
(defun PlayersSingletonFactory.jstatic_total ()
  (when (eq PlayersSingletonFactory.jcell_total :jnone) (setf PlayersSingletonFactory.jcell_total 0))
  PlayersSingletonFactory.jcell_total)
(defun (setf PlayersSingletonFactory.jstatic_total) (value) (setf PlayersSingletonFactory.jcell_total value))

(defun PlayersSingletonFactory.jnew_0 ()
  (let ((this (make-instance 'PlayersSingletonFactory)))
    (PlayersSingletonFactory.jinit_0 this)
    this))

(defun PlayersSingletonFactory.jinit_0 (this)
  this)


(JR.classPackage "PlayersSingletonFactory" "org.allbinary.game.input.form")

