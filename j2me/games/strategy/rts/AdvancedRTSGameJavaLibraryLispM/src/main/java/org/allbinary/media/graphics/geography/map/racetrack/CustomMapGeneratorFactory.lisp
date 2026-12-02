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

(defclass CustomMapGeneratorFactory (CustomMapGeneratorBaseFactory)
  ())

(defun CustomMapGeneratorFactory.jnew_0 ()
  (let ((this (make-instance 'CustomMapGeneratorFactory)))
    (CustomMapGeneratorFactory.jinit_0 this)
    this))

(defun CustomMapGeneratorFactory.jinit_0 (this)
  (JR.superInit "CustomMapGeneratorBaseFactory" 0 this)
  this)

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this CustomMapGeneratorFactory) _raceTrackGeographicMap)
  (declare (ignorable this _raceTrackGeographicMap))
  (let ()
    (block jreturn
        (return-from jreturn (CustomMapGenerator.jnew_1 _raceTrackGeographicMap)))))
(JR.inheritStatics "CustomMapGeneratorFactory" "CustomMapGeneratorBaseFactory")


(JR.classPackage "CustomMapGeneratorFactory" "org.allbinary.media.graphics.geography.map.racetrack")

