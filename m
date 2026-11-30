Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051703;
	b=wKpryF2zzcJUQqQHZJcdYlirXVLTxzMzuddCjpxTQ1yQW0hzv7/m/qVTrBw6dGIv4hpE
	 DA8xlNca1X+po6Yh0O5haVFhxGsQxNiSCJfSmRO1WCj/KeN9/ynmPrMZGUsFltGf1B/0j
	 Xp86JGAPJuyGL8VaGOAiirBD0Ek0YWF70FRG1xXAC01DVYn8yRZIXoObO7UAFr8TV/SWG
	 IxSSXbXwp4qN4+jqPYSikcHyLMtz+P2iBj8ki5E70WXS2wM1dOrr0kYL1a0VOQtvMoXOK
	 2yjUdLfNeksZpqcdu8TPdcg3FKqhtOXTJ+BTrIg0btUsswlS6keCyimZX80v+fxmIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=8br/h4Yo/pIZNsD9iiTyKC0F8ZEofW5sc+NomY+tKk8=;
	b=dHfhhd60iPLGZ/baTIbvTevFAsvbNJRgAsk/r8hIdmj0dIzYFrsglCa4QgHP8Xgm20e9
	 L7JTM4mFpKmbaFDF/VKShJRddDUikvo20yeXoHiQdPrXo3Bzc/mC3BlKL11B9nokyGzBX
	 mzMfC8gL21G88fUQ6YciqjXuTAM0BW/XbLitFNPAksm3SZwU4BMq4Rm2JMeaglTTR2ufb
	 sAbVvX4OGQVR21Nw8laHRlhUkAaX0+i2TgWwhhNhP2DZv2bciA3zAZjrd150yQWO+xyeC
	 cOtl75YiOES885zZITdRvZGub2wuepe+KezSNueMSNgLYg+A3c4XFzhLYS6/4pLCfrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czTy928y;
	arc=none smtp.remote-ip=209.85.222.70
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5722B606A330
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 15:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5722B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=czTy928y
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e171e35d7so1445860241.1
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 07:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796051702; x=1796656502; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8br/h4Yo/pIZNsD9iiTyKC0F8ZEofW5sc+NomY+tKk8=;
        b=czTy928yhxm0rmGzHC9ZbMoGL4B3y0dtFBbcJvi9gps4LQOSiArLV4y5YyvHRrKpRB
         0iwJ++cJyU1PfgKKgJzvPrShb9YUG1rGaX0O4xML1PvT4C00shWr7WN/PHZrnvRMDoO0
         S5ygKqXySJlSXTVGB/0pMnmUwjWRZs/dZ4OB7mnnW1QTcpFJKeUFumGpe58e1OvldiBm
         AayvXnfBQWmJYbbF8nxU2OFngqrfBPBkdqdF/5ntx7ObcOgmuI5CbJLtWLtgV0w49Pn1
         64UoMsmYwyvqssx9KIhc53v6ImOqmCX1lohcEt45XBcZnXH9HdEn3O5wEWOMN3VTJkXC
         YpKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796051702; x=1796656502;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8br/h4Yo/pIZNsD9iiTyKC0F8ZEofW5sc+NomY+tKk8=;
        b=I2FTiQbThkK9xKQZaxrnQngzRLqkjHZiIajrdtx/QCh6goJrTQIjod5H/t5nbDsrxR
         6zad0UkMtEbnEn5sp+ppVnA2HYtE2HbYMdOB4Lm9ah69eOz/SpHyfpmQG8MHg8F8RRtN
         89BAP3NRPSQSnw2/nspcq+4Sp/0+BRC7S87Mt3eHwVkKKYgXPA8/YYKCX1/C48nrEJKc
         SY84C199CTxsBTr0fwlp9GbUp4KzLcmft7RRSzZU87FNyb55SdiLOANbFTamcC23liJl
         YS+KVRcu9jrjgbC0DBkBNRvIcrSm/e02O4c2mlOmjbitew6PJTksIIXVSh8cGWA3+XDg
         rr7g==
X-Forwarded-Encrypted: i=1; AL+hErEoFLr9McmNave3GwpwN3cn4zThbyBz0h6NcT9UaPODg0X6RmQX+Cy73So2gXtPOZMeiESiOOQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/SBj3YZzVLwivFaxhVPdqrrFGXfu+Ve4LJO8sxeWGDhx3Jl8SS
	HOVmN9efcdtdQ4k+K31X77Ne3EzF87rUwaqV5CUPFzlOZZ57Jn2lkAt6ZYo6X453I4Qi5E7+myB
	nZdmlcWZPnw==
X-Received: from qvar26-n2.prod.google.com ([2002:a0c:f15a:0:20b0:921:7e88:f30])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6102:644d:b0:7a8:2a34:432e
 with SMTP id ada2fe7eead31-7d739356a57mr19467058137.9.1796051701728; Mon, 30
 Nov 2026 07:15:01 -0800 (PST)
Date: Mon, 30 Nov 2026 10:15:01 -0500
In-Reply-To: <179554612514.3135.4817357528010046097@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123184602.386372-1-edumazet@kernel.org> <179554612514.3135.4817357528010046097@kernel.org>
Message-ID: <willemb.4900d4289b26@google.com>
Subject: Re: [PATCH net] net/sched: fq_pie: clear memory_usage and flow
 backlog in fq_pie_reset()
From: willemb@google.com
To: netdev-bot+sashiko@kernel.org, edumazet@kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, netdev@vger.kernel.org, 
	jhs@mojatatu.com
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

bmV0ZGV2LWJvdCtzYXNoaWtvQCB3cm90ZToNCj4gVGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1
dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMSBwb3RlbnRpYWwNCj4gaXNzdWUocykgdG8g
Y29uc2lkZXIuDQoNCj4gQ3JpdGljYWw6IDAgwrcgSGlnaDogMSDCtyBNZWRpdW06IDAgwrcgTG93
OiAwDQoNCj4gSWYgeW91IGJlbGlldmUgbm9uZSBvZiB0aGUgaXNzdWVzIGFyZSBsZWdpdGltYXRl
LCBwbGVhc2UgcmVwbHkgdG8gZWFjaA0KPiBpc3N1ZSBvZiBNZWRpdW0gc2V2ZXJpdHkgb3IgaGln
aGVyIGFuZCBleHBsYWluIHdoeSB0aGUgQUkgaXMgd3JvbmcuDQo+IElmIGFueSBvZiB0aGVtIGFy
ZSBsZWdpdGltYXRlIGFuZCB5b3UgcGxhbiB0byByZXNwaW4sIHBsZWFzZSBsZXQgcGF0Y2h3b3Jr
DQo+IGtub3cgYnkgaW5jbHVkaW5nICJwdy1ib3Q6IGNyIiBhcyBhIHNlcGFyYXRlIGxpbmUgYXQg
dGhlIGVuZCBvZiB5b3VyIHJlcGx5DQo+IChvbmUgc3VjaCByZXBseSBwZXIgc2VyaWVzIGlzIGVu
b3VnaCkuDQoNCj4gLSBbSGlnaF0gVGhpcyBwYXRjaCBsZWF2ZXMgdGhlIHByb2JsZW0gaXQgZ2l2
ZXMgYXMgaXRzIHJlYXNvbiBmb3INCj4gICAgY2xlYXJpbmcgYGZsb3ctPmJhY2tsb2dgIGluIHBs
YWNlIGZvciB0aGUgZGVmYXVsdCBjb25maWd1cmF0aW9uLg0KDQo+IC0tDQoNCj4gbmV0L3NjaGVk
OiBmcV9waWU6IGNsZWFyIG1lbW9yeV91c2FnZSBhbmQgZmxvdyBiYWNrbG9nIGluIGZxX3BpZV9y
ZXNldCgpDQoNCj4gVGhpcyBjb21taXQgbWFrZXMgZnFfcGllX3Jlc2V0KCkgY2xlYXIgcS0+bWVt
b3J5X3VzYWdlLCBtYXRjaGluZw0KPiBmcV9jb2RlbF9yZXNldCgpLCBzbyB0YyBzdGF0aXN0aWNz
IGFuZCB0aGUgb3Zlcm1lbW9yeSBjb3VudGVyIHN0YXkgY29ycmVjdA0KPiBhZnRlciBhIG5vbi1l
bXB0eSBxZGlzYyBpcyByZXNldC4gSXQgYWxzbyBjbGVhcnMgZmxvdy0+YmFja2xvZywgc2luY2UN
Cj4gZnFfcGllX3RpbWVyKCkga2VlcHMgcGFzc2luZyBpdCB0byBwaWVfY2FsY3VsYXRlX3Byb2Jh
YmlsaXR5KCkgZm9yIGZsb3dzDQo+IHRoYXQgbm8gbG9uZ2VyIGhvbGQgcGFja2V0cy4NCg0KPiA+
IGRpZmYgLS1naXQgYS9uZXQvc2NoZWQvc2NoX2ZxX3BpZS5jIGIvbmV0L3NjaGVkL3NjaF9mcV9w
aWUuYw0KPiA+IGluZGV4IDU5ODI4NDdkZjhmODUuLmE1ZTJhODNlZmI2NzkgMTAwNjQ0DQo+ID4g
LS0tIGEvbmV0L3NjaGVkL3NjaF9mcV9waWUuYw0KPiA+ICsrKyBiL25ldC9zY2hlZC9zY2hfZnFf
cGllLmMNCj4gPiBAQCAtNTQ3LDEwICs1NDcsMTIgQEAgc3RhdGljIHZvaWQgZnFfcGllX3Jlc2V0
KHN0cnVjdCBRZGlzYyAqc2NoKQ0KPiA+ICAJCS8qIFJlbW92ZXMgYWxsIHBhY2tldHMgZnJvbSBm
bG93ICovDQo+ID4gIAkJcnRubF9rZnJlZV9za2JzKGZsb3ctPmhlYWQsIGZsb3ctPnRhaWwpOw0K
PiA+ICAJCWZsb3ctPmhlYWQgPSBOVUxMOw0KPiA+ICsJCWZsb3ctPmJhY2tsb2cgPSAwOw0KPiA+
DQo+ID4gIAkJSU5JVF9MSVNUX0hFQUQoJmZsb3ctPmZsb3djaGFpbik7DQo+ID4gIAkJcGllX3Zh
cnNfaW5pdCgmZmxvdy0+dmFycyk7DQoNCj4gW1NldmVyaXR5OiBIaWdoXQ0KPiBJcyBjbGVhcmlu
ZyBmbG93LT5iYWNrbG9nIGVub3VnaCB0byBzdG9wIGZxX3BpZV90aW1lcigpIGZyb20gZmVlZGlu
ZyBzdGFsZQ0KPiBwZXItZmxvdyBzdGF0ZSBpbnRvIHBpZV9jYWxjdWxhdGVfcHJvYmFiaWxpdHko
KT8NCg0KPiBXaXRoIHRoZSBkZWZhdWx0IGRxX3JhdGVfZXN0aW1hdG9yPTAsIHBpZV9jYWxjdWxh
dGVfcHJvYmFiaWxpdHkoKSBkb2VzIG5vdA0KPiBkZXJpdmUgdGhlIGRlbGF5IGZyb20gdGhlIGJh
Y2tsb2cgYXJndW1lbnQuIEl0IHJlYWRzIHRoZSBjYWNoZWQgdmFsdWVzOg0KDQo+IG5ldC9zY2hl
ZC9zY2hfcGllLmM6cGllX2NhbGN1bGF0ZV9wcm9iYWJpbGl0eSgpIHsNCj4gICAgICAuLi4NCj4g
CX0gZWxzZSB7DQo+IAkJcWRlbGF5ID0gdmFycy0+cWRlbGF5Ow0KPiAJCXFkZWxheV9vbGQgPSB2
YXJzLT5xZGVsYXlfb2xkOw0KPiAJfQ0KPiAgICAgIC4uLg0KPiAJZGVsdGEgKz0gYWxwaGEgKiAo
cWRlbGF5IC0gcGFyYW1zLT50YXJnZXQpOw0KPiAJZGVsdGEgKz0gYmV0YSAqIChxZGVsYXkgLSBx
ZGVsYXlfb2xkKTsNCj4gICAgICAuLi4NCj4gfQ0KDQo+IEluIHRoYXQgbW9kZSBiYWNrbG9nIG9u
bHkgZ2F0ZXMgdXBkYXRlX3Byb2Igd2hlbiBxZGVsYXkgaXMgMC4NCg0KPiBwaWVfdmFyc19pbml0
KCkgb25seSByZXNldHMgYnVyc3RfdGltZSwgZHFfdHN0YW1wLCBhY2N1X3Byb2IsIGRxX2NvdW50
IGFuZA0KPiBhdmdfZHFfcmF0ZS4gSXQgbGVhdmVzIHZhcnMtPnFkZWxheSwgdmFycy0+cWRlbGF5
X29sZCwgdmFycy0+cHJvYiBhbmQNCj4gdmFycy0+YmFja2xvZ19vbGQgYXMgdGhleSB3ZXJlLg0K
DQo+IFdoZW4gdGhlIGRlcXVldWUtdGltZSBlc3RpbWF0b3IgaXMgb2ZmLCBwaWVfcHJvY2Vzc19k
ZXF1ZXVlKCkgaXMgdGhlIG9ubHkNCj4gcGxhY2UgdGhhdCB3cml0ZXMgYSBmcmVzaCB2YXJzLT5x
ZGVsYXkuIFRoZSByZXNldCBmcmVlcyB0aGUgcGFja2V0cyAgDQo+IHdpdGhvdXQNCj4gZ29pbmcg
dGhyb3VnaCBpdC4gSWYgdGhlIGZsb3cgd2FzIGNvbmdlc3RlZCBhdCByZXNldCB0aW1lLCB2YXJz
LT5xZGVsYXkNCj4gdGhlcmVmb3JlIGtlZXBzIHRoZSBsYXN0IHNvam91cm4gdGltZSBvZiB0aGUg
cHVyZ2VkIHF1ZXVlLg0KDQo+IGFkYXB0X3RpbWVyIGlzIG9ubHkgc3RvcHBlZCBpbiBmcV9waWVf
ZGVzdHJveSgpLCBzbyBpdCBrZWVwcyBydW5uaW5nIGFmdGVyDQo+IGEgcmVzZXQgc3VjaCBhczoN
Cg0KPiBsaW5rd2F0Y2ggLT4gZGV2X2RlYWN0aXZhdGUoKSAtPiBkZXZfZGVhY3RpdmF0ZV9tYW55
KCkgLT4gIA0KPiBkZXZfcmVzZXRfcXVldWUoKQ0KPiAgICAtPiBxZGlzY19yZXNldCgpIC0+IGZx
X3BpZV9yZXNldCgpDQoNCj4gSWYgdGhlIHN0YWxlIHFkZWxheSBpcyBhYm92ZSB0YXJnZXQsIGNh
biBlYWNoIHR1cGRhdGUgcm91bmQgY29tcHV0ZSBhDQo+IHBvc2l0aXZlIGRlbHRhIGFuZCBrZWVw
IHJhaXNpbmcgcHJvYiBmb3IgYXMgbG9uZyBhcyB0aGUgZmxvdyBpcyBpZGxlPyBUaGUNCj4gZGVj
YXkgYnJhbmNoIGZvciBxZGVsYXkgPT0gMCAmJiBxZGVsYXlfb2xkID09IDAgbmV2ZXIgcnVucyBp
biB0aGF0IGNhc2UuDQo+IHByb2IgaXMgb25seSBjbGFtcGVkIHdoZW4gdGhlIHU2NCB3cmFwcywg
c28gaXQgbG9va3MgbGlrZSBpdCBjYW4gZ3JvdyBwYXN0DQo+IE1BWF9QUk9CLg0KDQo+IFdoZW4g
dHJhZmZpYyBoYXNoZWQgdG8gdGhhdCBidWNrZXQgY29tZXMgYmFjaywgdGhlIDE1MG1zIGJ1cnN0
X3RpbWUgcnVucw0KPiBvdXQuIEFmdGVyIHRoYXQsIHBpZV9kcm9wX2Vhcmx5KCkgbm8gbG9uZ2Vy
IHRha2VzIHRoaXMgZWFybHkgcmV0dXJuOg0KDQo+IAlpZiAoKHZhcnMtPnFkZWxheSA8IHBhcmFt
cy0+dGFyZ2V0IC8gMikgJiYNCj4gCSAgICAodmFycy0+cHJvYiA8IE1BWF9QUk9CIC8gNSkpDQo+
IAkJcmV0dXJuIGZhbHNlOw0KDQo+IFdvdWxkIHRoYXQgZmxvdyB0aGVuIHNlZSBhbG1vc3QgZXZl
cnkgcGFja2V0IGRyb3BwZWQgb25jZSBpdHMgYmFja2xvZw0KPiByZWFjaGVzIDIgTVRVPyBJdCBs
b29rcyBsaWtlIHRoaXMgd291bGQgbGFzdCB1bnRpbCBwcm9iIGRlY2F5cywgd2hpY2ggY2FuDQo+
IHRha2Ugc2Vjb25kcyBvciBsb25nZXIgZGVwZW5kaW5nIG9uIGhvdyBsb25nIHRoZSBmbG93IHdh
cyBpZGxlLg0KDQo+IFNob3VsZCB0aGUgcmVzZXQgcGF0aCBhbHNvIGNsZWFyIHZhcnMtPnFkZWxh
eSwgdmFycy0+cWRlbGF5X29sZCwgIA0KPiB2YXJzLT5wcm9iDQo+IGFuZCB2YXJzLT5iYWNrbG9n
X29sZD8gVGhhdCBjb3VsZCBnbyBlaXRoZXIgaW4gZnFfcGllX3Jlc2V0KCkgb3IgaW4gYQ0KPiBm
dWxsLXJlc2V0IGhlbHBlci4gcGllX3Jlc2V0KCkgaW4gc2NoX3BpZS5jIGFwcGVhcnMgdG8gaGF2
ZSB0aGUgc2FtZSBnYXAuDQoNClBUQUwgYXQgdGhpcy4NCg0KTG9va3MgbGlrZSBpdCBjYW4gZ28g
aW4gYSBzZXBhcmF0ZSBmb2xsb3ctdXAuDQoNCkFwcGx5aW5nIHRoaXMgZml4IGFzIGlzLg0K
