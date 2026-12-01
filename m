Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093544;
	b=oG2YEs0QiN9BN5ny19XvIoNWIsMyVqFuEBXEr+/v9XrQdfneOHo/jsK0HojvsIxltJ4V
	 V6GFhfj2ChD0ee8jXYA/BpB1HfKc4UC8t2JMNInVMnzmT+Ppq/O4cXMpYNFcsrcZ8PtML
	 Jfk3pA1ZX8+AoKuXQM7xcFHVZrXSTLS8IIp9GlpQwfI7otTLnYYE92UvhvEHCsP6bezkr
	 CPs9cNCHBIAeKvy/PtI7Qt07StHtc0q3BA8OL5jgTNurOl3iCZsQxg/o3NpJ6XG080OU5
	 F5vIIbmjk7fc+YKQurTSzCcUS6kX9RozKB2vR3to55Bva07mz7yBpahtpkb7Y7xe+5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=qyYF3AMZiZ4mnoCmfJRARWpfBGyZ26PnsYw+9vcDcrU=;
	b=EcNcNhVNgJ8cEftU/tSoQHs8rdQsDONZI3+4F7YuMU8kJc9UklxasA9HmzxJKG+TGgJx
	 AZZ79gFQmaCiKpaiUO6rDmd58bmCo21eq1XCIMn1vVn5epJAi7eWfy7q5eE4fyji93kLv
	 S5TOI5HFma/8LQufU3YENb6ShfddGgwdjlgI5d1ORiaQJmH3DseMh6LRud63bgAIcvTgS
	 Ro1VDI6rbswV0XtayTdM3hNUsA9KDSvlYb2HEHnYcVlRml3wTdfsT3MAI3QfDP2KkmRNl
	 8stgr4niMdHEc9OgSFbXIi/7ELS7Jb+teQiXiTAEpOI+xr5BCIgwIo52qMkSag/pyyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0jZsxaY;
	arc=none smtp.remote-ip=209.85.219.70
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E455606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 02:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E455606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h0jZsxaY
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9211d51dd37so220444046d6.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 18:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796093542; x=1796698342; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qyYF3AMZiZ4mnoCmfJRARWpfBGyZ26PnsYw+9vcDcrU=;
        b=h0jZsxaY/UEXY0iV33aJQpyIEfthiI1FEC+3cNSESLF4gbU282r4GbbdDrgC5xnMpJ
         ed+NtFG5IpvZefwGvO5zezsCVlXDr0/RtiIq9S6xX2H3xrtAPC0Eg/ExiBmgO78H1LW2
         XTO365ldc/UcbkBYMm9poIeZAr4QfebUQETHXN6YzZA0Mdlju+3lWRrLy13kcRyqEm5B
         fo5CiteDNbl3UhqezTd76mGjycdwR2F4g5/Ri+U5hKb7Q5iHab/W7iMFgXE56Z6kOYBm
         ux7/cQ5lpyi2Il+u6pJlzRiTCvdIbOy9roKOJ0jPYuFVmyp7VznnYicaeKC6Ctg3vSI6
         lsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796093542; x=1796698342;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qyYF3AMZiZ4mnoCmfJRARWpfBGyZ26PnsYw+9vcDcrU=;
        b=rRHk1e2r6g7JuoU7DMW6c65husnRBJsMtL4RzoFosCW/BChbFkN3hOSKsjvv48TZDC
         IgRoYwZ2FeMcOTTR0M4ZxjyxfbblCel00yAfcVBXicUXAbSfX/V2JLTxA4N45rFuC3w7
         KYZhZGfKQ60B6Fun7/3jLBf9CLXYtdNWGi+G4cS7IrGYGYrnSZzeuJ3CrO9kQIJgcCb/
         Fb0yuyuZWQ8YgJNAmf8Vjk0vKPi82/BDcyymICHTuf1R18glOKLGBudcuGNI0PQ+gNld
         t4qVmPYC4QOFD3AB17bPiB8Xc6/eW7hi8BHfGCGniV6VWtsvnE7xAnHvz1wpDylrd7DV
         324g==
X-Forwarded-Encrypted: i=1; AL+hErFvCP8Nqo3vO4+tqoZj74mCROVHGj4Zz0m1H5ad5U29f2qh5ctnMIxJYNXVm49Ab03eaUkY4ME=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mYm+znFbXUzd1SIrPTTmrBn1WJ3P6O4yX3C6SE3ZaqDYRMThF
	/4ec0zEVkX1ytrnbdDWdyKiWdgu3rbu+WvXm/aUH+0uoolz56ausiHMrY9GoCyhInRTlxEZ05IO
	adT81bwbPZQ==
X-Received: from qvbk15-n1.prod.google.com ([2002:a05:6214:61cf:10b0:921:29d:dab3])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:4413:b0:921:2ac0:980f
 with SMTP id 6a1803df08f44-92134ba4d22mr655335006d6.55.1796093542139; Mon, 30
 Nov 2026 18:52:22 -0800 (PST)
Date: Mon, 30 Nov 2026 21:52:21 -0500
In-Reply-To: <179553560643.3135.4325165389540156144@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123-ynl-scope-v2-1-f5b8c6bb31c1@kernel.org> <179553560643.3135.4325165389540156144@kernel.org>
Message-ID: <willemb.1bc16eae1189b@google.com>
Subject: Re: [PATCH net-next v2] tools: ynl-gen: avoid shadow local variable declarations
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, horms@kernel.org
Cc: donald.hunter@gmail.com, kuba@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, pabeni@redhat.com, ast@fiberby.net, cel@kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMiBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMCDCtyBNZWRpdW06IDEgwrcgTG93
OiAxDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbTWVkaXVtXSBJbiBgX211bHRpX3BhcnNlKClgICh0b29scy9uZXQveW5s
L3B5eW5sL3lubF9nZW5fYy5weSksIHRoZQ0KPiAgICBwYXRjaCBtb3ZlcyB0aGUgcGVyLWF0dHJp
YnV0ZSBjb3VudGVyIGRlY2xhcmF0aW9ucyBgdW5zaWduZWQgaW504oCmDQo+IC0gW0xvd10gSW4g
YF9tdWx0aV9wYXJzZSgpYCwgdGhlIHBhdGNoIHJlbW92ZXMgdGhlIGJsb2NrLWxvY2FsDQo+ICAg
IGByaS5jdy5wKCd1bnNpZ25lZCBpbnQgbGVuOycpYCBmcm9tIHRoZSBtdWx0aS1hdHRyIHN0cmlu
ZyBicmFuY2ggYnV04oCmDQoNCj4gLS0NCg0KPiB0b29sczogeW5sLWdlbjogYXZvaWQgc2hhZG93
IGxvY2FsIHZhcmlhYmxlIGRlY2xhcmF0aW9ucw0KDQo+IFRoaXMgY29tbWl0IG1vdmVzIHRoZSBi
bG9jay1zY29wZWQgbGVuIGRlY2xhcmF0aW9ucyBpbiBfbXVsdGlfcGFyc2UoKSB0bw0KPiBmdW5j
dGlvbiBzY29wZSwgdXNpbmcgdGhlIHNldC1iYXNlZCBtZWNoYW5pc20gZnJvbSBjb21taXQgMDk5
OTAyZmM2NmY4LiBJdA0KPiBhbHNvIHJlbmFtZXMgdGhlIHNpemVfdCB2YXJpYW50IG9mIGxlbiB0
byBzaXplLCBzbyB0d28gdmFyaWFibGVzIHdpdGgNCj4gZGlmZmVyZW50IHR5cGVzIGRvbid0IHNo
YXJlIGEgbmFtZSBpbiB0aGUgc2FtZSBzY29wZS4NCg0KPiA+IGRpZmYgLS1naXQgYS90b29scy9u
ZXQveW5sL3B5eW5sL3lubF9nZW5fYy5weSAgDQo+IGIvdG9vbHMvbmV0L3lubC9weXlubC95bmxf
Z2VuX2MucHkNCj4gPiBpbmRleCA0YWNhNTEzOTZhOWUyLi44MGI1NDE2MTlkZjQ5IDEwMDc1NQ0K
PiA+IC0tLSBhL3Rvb2xzL25ldC95bmwvcHl5bmwveW5sX2dlbl9jLnB5DQo+ID4gKysrIGIvdG9v
bHMvbmV0L3lubC9weXlubC95bmxfZ2VuX2MucHkNCg0KPiBbIC4uLiBdDQoNCj4gPiBAQCAtMjIx
OCw3ICsyMjE4LDE0IEBAIGRlZiBfbXVsdGlfcGFyc2UocmksIHN0cnVjdCwgaW5pdF9saW5lcywg
IA0KPiBsb2NhbF92YXJzKToNCj4gPiAgICAgIGFsbF9tdWx0aSA9IGluZGV4ZWRfYXJyYXlzIHwg
bXVsdGlfYXR0cnMNCj4gPg0KPiA+ICAgICAgZm9yIGFyZyBpbiBzb3J0ZWQoYWxsX211bHRpKToN
Cj4gPiAtICAgICAgICBsb2NhbF92YXJzLmFwcGVuZChmInVuc2lnbmVkIGludCBuX3tzdHJ1Y3Rb
YXJnXS5jX25hbWV9ID0gMDsiKQ0KPiA+ICsgICAgICAgIGFzcGVjID0gc3RydWN0W2FyZ10NCj4g
PiArICAgICAgICB2YXJfc2V0LmFkZChmJ3Vuc2lnbmVkIGludCBuX3tzdHJ1Y3RbYXJnXS5jX25h
bWV9ID0gMDsnKQ0KPiA+ICsgICAgICAgIGlmIGFzcGVjLnR5cGUgPT0gJ2JpbmFyeScgYW5kICdz
dHJ1Y3QnIGluIGFzcGVjOg0KPiA+ICsgICAgICAgICAgICB2YXJfc2V0LmFkZCgnc2l6ZV90IHNp
emU7JykNCj4gPiArICAgICAgICBlbGlmIGFzcGVjLnR5cGUgPT0gJ3N0cmluZyc6DQo+ID4gKyAg
ICAgICAgICAgIHZhcl9zZXQuYWRkKCd1bnNpZ25lZCBpbnQgbGVuOycpDQo+ID4gKw0KPiA+ICsg
ICAgbG9jYWxfdmFycyArPSBsaXN0KHZhcl9zZXQpDQoNCj4gW1NldmVyaXR5OiBNZWRpdW1dDQoN
Cj4gQ2FuIHRoaXMgbWFrZSB0aGUgZ2VuZXJhdG9yIG91dHB1dCBkaWZmZXIgZnJvbSBydW4gdG8g
cnVuPw0KDQo+IFRoZSBuXyBjb3VudGVyIGRlY2xhcmF0aW9ucyB1c2VkIHRvIGJlIGFwcGVuZGVk
IGluIHNvcnRlZChhbGxfbXVsdGkpDQo+IG9yZGVyLiBOb3cgdGhleSBnbyBpbnRvIHZhcl9zZXQu
IFRoZSBvcmRlciBvZiBsaXN0KHZhcl9zZXQpIGZvbGxvd3MNCj4gUHl0aG9uJ3Mgc2V0IGl0ZXJh
dGlvbiBvcmRlciwgd2hpY2ggZGVwZW5kcyBvbiB0aGUgcmFuZG9taXplZCBzdHIgaGFzaA0KPiAo
UFlUSE9OSEFTSFNFRUQpLg0KDQo+IEFmdGVyIHRoYXQsIENvZGVXcml0ZXIud3JpdGVfZnVuY19s
dmFyKCkgb25seSBkb2VzOg0KDQo+ICAgICAgICAgIGxvY2FsX3ZhcnMuc29ydChrZXk9bGVuLCBy
ZXZlcnNlPVRydWUpDQoNCj4gVGhhdCBzb3J0IGlzIHN0YWJsZSBhbmQgdXNlcyBvbmx5IHRoZSBs
ZW5ndGguIERlY2xhcmF0aW9ucyBvZiBlcXVhbCBsZW5ndGgNCj4ga2VlcCB3aGF0ZXZlciBvcmRl
ciB0aGUgc2V0IGdhdmUgdGhlbS4NCg0KPiBUaGlzIGxvb2tzIHJlYWNoYWJsZSBpbi10cmVlIHRv
ZGF5LiBJbiAgDQo+IERvY3VtZW50YXRpb24vbmV0bGluay9zcGVjcy9uZnNkLnlhbWwsDQo+IHRo
ZSBzZXJ2ZXItc3RhdHMtZ2V0IGR1bXAgcmVwbHkgaGFzIHRoZSBtdWx0aS1hdHRyIG1lbWJlcnMg
cHJvYzItb3BzLA0KPiBwcm9jMy1vcHMgYW5kIHByb2M0LW9wcy4gVGhleSBnZW5lcmF0ZToNCg0K
PiAgICAgIHVuc2lnbmVkIGludCBuX3Byb2MyX29wcyA9IDA7DQo+ICAgICAgdW5zaWduZWQgaW50
IG5fcHJvYzNfb3BzID0gMDsNCj4gICAgICB1bnNpZ25lZCBpbnQgbl9wcm9jNF9vcHMgPSAwOw0K
DQo+IEFsbCB0aHJlZSBoYXZlIHRoZSBzYW1lIGxlbmd0aC4gVGhlaXIgb3JkZXIgaW4gdGhlIGdl
bmVyYXRlZCBuZnNkLXVzZXIuYw0KPiBwYXJzZSBmdW5jdGlvbiBjYW4gY2hhbmdlIGJldHdlZW4g
cnVucyBvbiB0aGUgc2FtZSBzcGVjLiBUaGF0IGh1cnRzDQo+IHJlcHJvZHVjaWJsZSBidWlsZHMg
b2YgdGhlIFlOTCB1c2VyIGxpYnJhcnkuIEl0IGFsc28gZGVmZWF0cyB0aGUNCj4gZmlsZWNtcC5j
bXAoKSBjaGVjayBpbiBDb2RlV3JpdGVyIHRoYXQgc2tpcHMgcmV3cml0aW5nIHVuY2hhbmdlZCBv
dXRwdXQuDQoNCj4gVGhlIG5fIG5hbWVzIGFyZSBhbHJlYWR5IHVuaXF1ZSBwZXIgYXR0cmlidXRl
LCBzbyB0aGV5IGRvbid0IG5lZWQNCj4gZGVkdXBsaWNhdGlvbjsgb25seSBsZW4gYW5kIHNpemUg
ZG8uIFdvdWxkIGl0IHdvcmsgdG8ga2VlcA0KPiBsb2NhbF92YXJzLmFwcGVuZCgpIGZvciB0aGUg
bl8gY291bnRlcnMsIG9yIHRvIHVzZQ0KPiBsb2NhbF92YXJzICs9IHNvcnRlZCh2YXJfc2V0KSBp
bnN0ZWFkPw0KDQo+IFRoZSBjb21taXQgbWVzc2FnZSBhbHNvIGRvZXNuJ3QgbWVudGlvbiB0aGF0
IHRoZSBuXyBkZWNsYXJhdGlvbnMgbm93IGdvDQo+IGludG8gdGhlIHNldC4NCg0KUFRBTCBhdCB0
aGlzIHNhc2hpa28gY29tbWVudA0KDQo+ID4NCj4gPiAgICAgIHJpLmN3LmJsb2NrX3N0YXJ0KCkN
Cj4gPiAgICAgIHJpLmN3LndyaXRlX2Z1bmNfbHZhcihsb2NhbF92YXJzKQ0KPiA+IEBAIC0yMzA0
LDEzICsyMzExLDEyIEBAIGRlZiBfbXVsdGlfcGFyc2UocmksIHN0cnVjdCwgaW5pdF9saW5lcywg
IA0KPiBsb2NhbF92YXJzKToNCg0KPiBbIC4uLiBdDQoNCj4gPiAgICAgICAgICBlbGlmIGFzcGVj
LnR5cGUgPT0gJ3N0cmluZyc6DQo+ID4gLSAgICAgICAgICAgIHJpLmN3LnAoJ3Vuc2lnbmVkIGlu
dCBsZW47JykNCj4gPiAgICAgICAgICAgICAgcmkuY3cubmwoKQ0KPiA+ICAgICAgICAgICAgICBy
aS5jdy5wKCdsZW4gPSBzdHJubGVuKHlubF9hdHRyX2dldF9zdHIoYXR0ciksICANCj4geW5sX2F0
dHJfZGF0YV9sZW4oYXR0cikpOycpDQoNCj4gW1NldmVyaXR5OiBMb3ddDQoNCj4gVGhpcyBpc24n
dCBhIGJ1ZywgYnV0IHNob3VsZCB0aGUgcmkuY3cubmwoKSBiZSByZW1vdmVkIGFsb25nIHdpdGgg
dGhlDQo+IGRlY2xhcmF0aW9uPw0KDQo+IFRoaXMgYnJhbmNoIGlzIGVtaXR0ZWQgcmlnaHQgYWZ0
ZXIgYmxvY2tfc3RhcnQoKSBvcGVucyB0aGUNCj4gaWYgKHlubF9hdHRyX3R5cGUoYXR0cikgPT0g
Li4uKSBibG9jay4gQ29kZVdyaXRlci5wKCkgd3JpdGVzIHRoZSBwZW5kaW5nDQo+IG5ld2xpbmUg
YmVmb3JlIHRoZSBuZXh0IGxpbmUsIHNvIHRoZSBnZW5lcmF0ZWQgQyBub3cgaGFzIGEgYmxhbmsg
bGluZQ0KPiByaWdodCBhZnRlciB0aGUgb3BlbmluZyBicmFjZS4gY2hlY2twYXRjaCBmbGFncyB0
aGF0ICgiQmxhbmsgbGluZXMgYXJlbid0DQo+IG5lY2Vzc2FyeSBhZnRlciBhbiBvcGVuIGJyYWNl
IikuDQoNCj4gLS0NCj4gU2FzaGlrbyBBSSByZXZpZXcgwrcgIA0KPiBodHRwczovL25ldGRldi1h
aS5ib3RzLmxpbnV4LmRldi9zYXNoaWtvLyMvcGF0Y2hzZXQvMjAyNjExMjMteW5sLXNjb3BlLXYy
LTEtZjViOGM2YmIzMWMxJTQwa2VybmVsLm9yZw0KDQoNCg==
