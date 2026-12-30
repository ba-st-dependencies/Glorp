"
Tests the portability methods in the Dialect class.
"
Class {
	#name : #GlorpDialectTest,
	#superclass : #GlorpTestCase,
	#category : #'Glorp-Unit-Tests-Tests'
}

{ #category : #tests }
GlorpDialectTest >> testBlockArgumentCount [

	self assert: (Dialect argumentCountFor: [3]) equals: 0.
	self assert: (Dialect argumentCountFor: [:a | 3]) equals: 1.
	self assert: (Dialect argumentCountFor: [:a :b | a <= b]) equals: 2
]

{ #category : #tests }
GlorpDialectTest >> testClassImportLookup [

	self
		assert: (Dialect
				 lookupClassNamed: 'AccessCast'
				 inContextOf: GlorpDescriptorSystemWithNamespaces
				 ifAbsent: [ nil ]) == AccessCast
		description: 'We cannot find a class visible in the environment of this class, not imported'.

	self
		assert: (Dialect
				 lookupClassNamed: 'GlorpTestClassInNamespace'
				 inContextOf: GlorpDescriptorSystemWithNamespaces
				 ifAbsent: [ nil ]) == GlorpTestClassInNamespace
		description: 'We cannot find a class imported by the class but not visible in its environment'
]

{ #category : #tests }
GlorpDialectTest >> testConvertBetweenStringsAndByteArrays [

	| string bytes |
	string := String with: $a with: (Character value: 16rE9) with: (Character value: 16r2022).
	bytes := #[ 97 195 169 226 128 162 ].

	self assert: (Dialect convert: string toByteArrayWithEncoding: #utf8) equals: bytes.
	self assert: (Dialect convert: bytes toStringWithEncoding: #utf8) equals: string
]

{ #category : #tests }
GlorpDialectTest >> testTimeSetMillisecond [

	| time oldMs oldSec oldMin newMs |
	Dialect supportsMillisecondsInTimes ifFalse: [^self].
	time := Time now.
	oldMs := time milliseconds.
	oldSec := time seconds truncated.
	oldMin := time minutes.
	newMs := oldMs > 989 ifTrue: [3] ifFalse: [oldMs + 10].
	time millisecond: newMs.
	self assert: time milliseconds equals: newMs.
	self assert: time seconds truncated equals: oldSec.
	self assert: time minutes equals: oldMin
]

{ #category : #tests }
GlorpDialectTest >> testTokensBasedOn [

	self assert: (Dialect tokensBasedOn: '.' in: 'abc.def.ghi') asArray equals: #('abc' 'def' 'ghi')
]
