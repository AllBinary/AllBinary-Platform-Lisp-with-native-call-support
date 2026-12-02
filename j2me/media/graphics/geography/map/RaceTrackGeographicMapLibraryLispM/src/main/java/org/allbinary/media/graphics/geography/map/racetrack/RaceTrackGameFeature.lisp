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

(defclass RaceTrackGameFeature (GameFeature)
  ())

(defvar RaceTrackGameFeature.jcell_MINI_MAP :jnone)
(defun RaceTrackGameFeature.jstatic_MINI_MAP ()
  (when (eq RaceTrackGameFeature.jcell_MINI_MAP :jnone) (setf RaceTrackGameFeature.jcell_MINI_MAP (RaceTrackGameFeature.jnew_1 "Mini Map")))
  RaceTrackGameFeature.jcell_MINI_MAP)
(defun (setf RaceTrackGameFeature.jstatic_MINI_MAP) (value) (setf RaceTrackGameFeature.jcell_MINI_MAP value))

(defvar RaceTrackGameFeature.jcell_AUTO_FINISH_AI :jnone)
(defun RaceTrackGameFeature.jstatic_AUTO_FINISH_AI ()
  (when (eq RaceTrackGameFeature.jcell_AUTO_FINISH_AI :jnone) (setf RaceTrackGameFeature.jcell_AUTO_FINISH_AI (RaceTrackGameFeature.jnew_1 "Auto Finish AI")))
  RaceTrackGameFeature.jcell_AUTO_FINISH_AI)
(defun (setf RaceTrackGameFeature.jstatic_AUTO_FINISH_AI) (value) (setf RaceTrackGameFeature.jcell_AUTO_FINISH_AI value))

    
(defun RaceTrackGameFeature.jnew_1 (_name)
  (declare (ignorable _name))
  (let ((this (make-instance 'RaceTrackGameFeature)))
    (RaceTrackGameFeature.jinit_1 this _name)
    this))

(defun RaceTrackGameFeature.jinit_1 (this _name)
  (declare (ignorable this _name))
  (let ()
    (block jreturn
        (progn (JR.superInit "GameFeature" 1 this _name) nil)))
  this)
(JR.inheritStatics "RaceTrackGameFeature" "GameFeature")


(JR.classPackage "RaceTrackGameFeature" "org.allbinary.media.graphics.geography.map.racetrack")

