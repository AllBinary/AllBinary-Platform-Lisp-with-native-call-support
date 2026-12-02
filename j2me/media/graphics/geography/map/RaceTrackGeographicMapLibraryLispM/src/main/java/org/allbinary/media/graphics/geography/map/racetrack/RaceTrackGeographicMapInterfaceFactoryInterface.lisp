;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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

(defclass RaceTrackGeographicMapInterfaceFactoryInterface (JObject)
  ())

(defun RaceTrackGeographicMapInterfaceFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'RaceTrackGeographicMapInterfaceFactoryInterface)))
    (RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 this)
    this))

(defun RaceTrackGeographicMapInterfaceFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getLevelInstance_1) (defgeneric jm_getLevelInstance_1 (this p1)))
(defmethod jm_getLevelInstance_1 ((this RaceTrackGeographicMapInterfaceFactoryInterface) _id)
  (declare (ignorable this _id))
  (error (JR.newException "AbstractMethodError" "getLevelInstance")))

    
(unless (fboundp 'jm_getTrackInstance_1) (defgeneric jm_getTrackInstance_1 (this p1)))
(defmethod jm_getTrackInstance_1 ((this RaceTrackGeographicMapInterfaceFactoryInterface) _id)
  (declare (ignorable this _id))
  (error (JR.newException "AbstractMethodError" "getTrackInstance")))


(JR.classPackage "RaceTrackGeographicMapInterfaceFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

