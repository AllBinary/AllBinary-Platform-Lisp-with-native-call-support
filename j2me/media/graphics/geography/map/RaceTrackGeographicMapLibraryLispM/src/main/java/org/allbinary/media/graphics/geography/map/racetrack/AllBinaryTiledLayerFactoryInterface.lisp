;;;; Generated Code Do Not Modify
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AllBinaryTiledLayerFactoryInterface (JObject)
  ())

(defun AllBinaryTiledLayerFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'AllBinaryTiledLayerFactoryInterface)))
    (AllBinaryTiledLayerFactoryInterface.jinit_0 this)
    this))

(defun AllBinaryTiledLayerFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_2) (defgeneric jm_getInstance_2 (this p1 p2)))
(defmethod jm_getInstance_2 ((this AllBinaryTiledLayerFactoryInterface) _raceTrackInfo _raceTrackData)
  (declare (ignorable this _raceTrackInfo _raceTrackData))
  (error (JR.newException "AbstractMethodError" "getInstance")))

    
(unless (fboundp 'jm_getMiniInstance_1) (defgeneric jm_getMiniInstance_1 (this p1)))
(defmethod jm_getMiniInstance_1 ((this AllBinaryTiledLayerFactoryInterface) _raceTrackData)
  (declare (ignorable this _raceTrackData))
  (error (JR.newException "AbstractMethodError" "getMiniInstance")))


(JR.classPackage "AllBinaryTiledLayerFactoryInterface" "org.allbinary.media.graphics.geography.map.racetrack")

