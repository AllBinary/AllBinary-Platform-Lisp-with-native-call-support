;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass CustomMapGeneratorBaseFactory (JObject)
  ())

(defvar CustomMapGeneratorBaseFactory.jcell_instance :jnone)
(defun CustomMapGeneratorBaseFactory.jstatic_instance ()
  (when (eq CustomMapGeneratorBaseFactory.jcell_instance :jnone) (setf CustomMapGeneratorBaseFactory.jcell_instance (CustomMapGeneratorBaseFactory.jnew_0)))
  CustomMapGeneratorBaseFactory.jcell_instance)
(defun (setf CustomMapGeneratorBaseFactory.jstatic_instance) (value) (setf CustomMapGeneratorBaseFactory.jcell_instance value))

    
(defun CustomMapGeneratorBaseFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (CustomMapGeneratorBaseFactory.jstatic_instance)))))

    
(defun CustomMapGeneratorBaseFactory.jnew_0 ()
  (let ((this (make-instance 'CustomMapGeneratorBaseFactory)))
    (CustomMapGeneratorBaseFactory.jinit_0 this)
    this))

(defun CustomMapGeneratorBaseFactory.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this CustomMapGeneratorBaseFactory) _raceTrackGeographicMap)
  (declare (ignorable this _raceTrackGeographicMap))
  (let ()
    (block jreturn
        (return-from jreturn (CustomMapGeneratorBase.jnew_0)))))


(JR.classPackage "CustomMapGeneratorBaseFactory" "org.allbinary.media.graphics.geography.map.racetrack")

