Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796529349;
	b=3jhTnjMUswEHvhbpWnKF+SImUHbxY8ybTRQPjxLqWGiADxyZ8tv2kOnUA89ghAwPzGpG
	 xGG9IMlRiLA53a2q2dk6kLIUoQCjHKj/KY5xxRPpzOxd+MvrrSy2q9jospByaIeENqlLf
	 F2dRoUMFXXAiHgynxxfwHwkq6pQ5aJDyHVDMgprGWgOn3QJs71IH+aBfyf/S/VVTJsV9U
	 36oxvB0Gmj/ZUkLMB023i+r6vqxHCCkagfD09MlnYyCntNQzhWoT4JQoMgwGoTpd4n7NS
	 w6S9SpPrQ+LN6veiDIMQubPgkdkfnLaf7XtCtiihgd5kANZzRoVyQtfjJD9xJqYKWrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796529349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=0LFgUsPgK//jpW96RmSpj24MlSbVZkmAqunLUSjX1i4=;
	b=SYgS+BqDmuK+lFSFkr84MdSmWHXXtHlJs9o+riOSgRcewAEXc5fe/qwBmp0h9i9GL5U3
	 8mBw85lRrVzlBEcNmlcCtaQY5MHI80fn4n7Hro1T/sFeYB1/0/BeiXP72G9ptBkyJBc/i
	 3gWiTe+ODbTFfDLZfGtgRQvdt7/XQwFf6PfyXRdoCqxbvvQN1DPBtAuQMoU9hHAa8DXoq
	 TZT5cFG8jfyBlu+v68J93O+oJdDpWUC3ivAvn3GfaY8GHqy0Pj1uql99OlpfnL+EhGd7I
	 cokgIMAbkk2gBgDwyCVutoLIXk4HUtJqeelj8FFe5CzCGwl9CWp39QdEq4gSh0k6Bag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bg3TFKuV;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E758A606A322
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 03:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E758A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bg3TFKuV
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921dfc28e5aso21191676d6.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 19:55:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796529347; x=1797134147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0LFgUsPgK//jpW96RmSpj24MlSbVZkmAqunLUSjX1i4=;
        b=bg3TFKuVOvsmC5e4gYUV1tTZiDjGrhUt3yQomVbkHiY4NBPi1rhdM2CoGhmw9Eu9wn
         4RJkO3gaILw1YhsGGrXuXxKqS3quwpyMH8LOB9L2aSlENW1Vixoy8UBGQfloQ4bJ+aQf
         dX+T49dcLh9VgM8sckZMduk17vQN7tT+I6CVhDqGkysua2PcP99Em8ukv4SbCai8fJMW
         ERXcv9qzfv3ML0LgoCwyTmdQ/3YoPuvVOMxSXEZzB7JyKW2rRFJT9WAW+x9JP3C3AxCk
         MZmKHy9GnUEndBvydtKk6KTe2H2uhrFzCRVMVNQUDmIZQVv+EIKS7O4+dCVsJIo6NDBB
         o50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796529347; x=1797134147;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0LFgUsPgK//jpW96RmSpj24MlSbVZkmAqunLUSjX1i4=;
        b=Syg8ByysO7HvPjx/D+f+wmWT25/xeDINlMWrf/LXosusGMzg9BqmraZXQys+inyYUh
         pRIufgsAxPwat5CIRb11Hp6hIqzzTBSzCysMpEJINu5OHQpib8gBMUmBGTNTJf38xrmz
         gFjX6UbGvQDhPVtZxDM+0/4GSo47eEYA/rbAHt3wPEBQAEM11C53/M0QPKYrto7Ano3a
         laNGlboVkoY1gFuR9l9q66vHIRZLFZKZYG9hDQhyhNrURB1x+mquavwgSbp1xuiIxzZZ
         Fb7BzjDx8XhEZijm2DDXMjAaChnIS6Vd3Wrs+0QtyhLqXEq4u46k/gTrRh0Efj1DTts4
         3h4g==
X-Forwarded-Encrypted: i=1; AL+hErEGIAWn3oq1kgLg/JP/VQOBcEH8uUWgH3sTSyIuKWMuDLerDMHritEILBNZ8HD2h3nbEzcWYss=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbvyrPyQyJlqHgb1TcdAsaDcrKtNt6qMhzRiuIwrRRdNPhfpLf
	Iedm3QJIeVlsyQOHzYLx31MCasGS4DbqLsZnwShImvrMF9eg2tXDR4gKHWfJKC1TkzEyI+UnOlp
	51SWvI9ECxg==
X-Received: from qvtb5.prod.google.com ([2002:a05:6214:1145:b0:91c:891d:4680])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6214:130d:b0:921:227f:6971
 with SMTP id 6a1803df08f44-921e247914dmr91681676d6.36.1796529347149; Sat, 05
 Dec 2026 19:55:47 -0800 (PST)
Date: Sat, 05 Dec 2026 22:55:46 -0500
In-Reply-To: <20261128165206.3248835-5-julius@bairaktaris.de>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261128165206.3248835-1-julius@bairaktaris.de> <20261128165206.3248835-5-julius@bairaktaris.de>
Message-ID: <willemb.2503258e211d8@google.com>
Subject: Re: [PATCH net 4/6] net: dsa: do not hand a switch a bridge number
 above its limit
From: willemb@google.com
To: Julius Bairaktaris <julius@bairaktaris.de>, Andrew Lunn <andrew@lunn.ch>, 
	Vladimir Oltean <olteanv@gmail.com>, netdev@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	"=?UTF-8?B?QWx2aW4gxaBpcHJhZ2E=?=" <alvin.sipraga@analog.com>, Linus Walleij <linusw@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, Pawel Dembicki <paweldembicki@gmail.com>, 
	Tobias Waldekranz <tobias@waldekranz.com>, Daniel Golle <daniel@makrotopia.org>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes
Content-Transfer-Encoding: base64

SnVsaXVzIEJhaXJha3RhcmlzIHdyb3RlOg0KPiBCcmlkZ2UgbnVtYmVycyBhcmUgdW5pcXVlIGFj
cm9zcyBhbGwgRFNBIHRyZWVzLCBhbmQgZWFjaCBzd2l0Y2ggdGVsbHMNCj4gZHNhX2JyaWRnZV9u
dW1fZ2V0KCkgdGhlIGxhcmdlc3QgbnVtYmVyIGl0IGNhbiB1c2UgKG1heF9udW1fYnJpZGdlcyku
DQo+IFRoZSBsaW1pdCBpcyBjaGVja2VkIG9ubHkgd2hlbiB0aGUgYnJpZGdlIGdldHMgaXRzIG51
bWJlci4gQSBzd2l0Y2gNCj4gdGhhdCBqb2lucyBhIGJyaWRnZSB3aGljaCBhbm90aGVyIHN3aXRj
aCwgd2l0aCBhIGxhcmdlciBsaW1pdCwgaGFzDQo+IG51bWJlcmVkIGFscmVhZHkgZ2V0cyB0aGF0
IG51bWJlciB1bmNoZWNrZWQuIFdpdGggYW4gbXY4OGU2eHh4IHRyZWUNCj4gKGxpbWl0IHVwIHRv
IDMxKSBvciBhbiBteGw4NjJ4eCB0cmVlICg0OCkgYmVzaWRlIGEgc2phMTEwNSBvciB2c2M3M3h4
DQo+IHRyZWUgKERTQV9UQUdfODAyMVFfTUFYX05VTV9CUklER0VTLCA3KSBhbmQgZWlnaHQgb3Ig
bW9yZSBvZmZsb2FkZWQNCj4gYnJpZGdlcywgdGhlIHRhZ184MDIxcSBzd2l0Y2ggZW5jb2RlcyBu
dW1iZXIgOSBpbiB0aGUgdGhyZWUgVkJJRCBiaXRzIG9mDQo+IGl0cyBicmlkZ2UgVkxBTiAoZHNh
X3RhZ184MDIxcV9icmlkZ2VfdmlkKCkpLCBzbyBicmlkZ2UgOSBnZXRzIHRoZSBWTEFODQo+IG9m
IGJyaWRnZSAxIGFuZCB0aGUgdHdvIHNoYXJlIGEgYnJvYWRjYXN0IGRvbWFpbiBpbiB0aGUgc3dp
dGNoLiBBbg0KPiBteGw4NjJ4eCB0cmVlIGJlc2lkZSBhbiBtdjg4ZTZ4eHggb25lIHdpdGggMzIg
b3IgbW9yZSBicmlkZ2VzIG92ZXJmbG93cw0KPiB0aGUgZGV2aWNlIGZpZWxkIG9mIHRoZSBEU0Eg
aGVhZGVyIGluIHRoZSBzYW1lIHdheS4NCg0KPiBSZXR1cm4gMCBmb3IgYSBudW1iZXIgYmV5b25k
IHRoZSBsaW1pdCBpbiB0aGF0IGNhc2UgdG9vLiBSZWZ1c2UgdGhlDQo+IHNhbWUgaW4gZHNhX3Bv
cnRfYnJpZGdlX2NyZWF0ZSgpIHdoZW4gdGhlIGJyaWRnZSBpcyBmb3VuZCBpbiB0aGUgdHJlZSwN
Cj4gd2hlcmUgYW5vdGhlciBzd2l0Y2ggb2YgdGhlIHRyZWUgbWF5IGhhdmUgbnVtYmVyZWQgaXQg
YmV5b25kIHRoaXMNCj4gc3dpdGNoJ3MgbGltaXQsIG9yIG5vdCBhdCBhbGw6IGFuIG12ODhlNnh4
eCBjaGlwIHdpdGhvdXQgYSBQVlQgaGFzDQo+IG1heF9udW1fYnJpZGdlcyAwIGFuZCBsZWF2ZXMg
dGhlIGJyaWRnZSBhdCBudW1iZXIgMCwgd2hpY2ggYSBjaGlwIHdpdGgNCj4gYSBQVlQgd291bGQg
dGFrZS4gVGhlIHBvcnQgaXMgdGhlbiBicmlkZ2VkIGluIHNvZnR3YXJlICgiUmFuZ2Ugb2YNCj4g
b2ZmbG9hZGFibGUgYnJpZGdlcyBleGNlZWRlZCIpLCBhcyBhIHBvcnQgdGhhdCBqb2lucyBhIG5l
dyBicmlkZ2UNCj4gYmV5b25kIHRoZSBsaW1pdCBhbHJlYWR5IGlzLg0KDQo+IEZvdW5kIGJ5IGFu
IExMTSByZXZpZXcgKENsYXVkZSksIGFuZCByZXByb2R1Y2VkIGluIFFFTVUgd2l0aCBkc2FfbG9v
cC4NCg0KPiBGaXhlczogZjVlMTY1ZTcyYjI5ICgibmV0OiBkc2E6IHRyYWNrIHVuaXF1ZSBicmlk
Z2UgbnVtYmVycyBhY3Jvc3MgYWxsICANCj4gRFNBIHN3aXRjaCB0cmVlcyIpDQo+IFNpZ25lZC1v
ZmYtYnk6IEp1bGl1cyBCYWlyYWt0YXJpcyA8anVsaXVzQGJhaXJha3RhcmlzLmRlPg0KDQogICBu
ZXQvZHNhL2RzYS5jOjEzMC0xNDMsIDE0NywgMTY3IChkc2FfYnJpZGdlX251bV9maW5kIC8gIA0K
ZHNhX2JyaWRnZV9udW1fZ2V0KToNCiAgIFBhdGNoIDQvNiByZWxpZXMgb24gZHNhX2JyaWRnZV9u
dW1fZmluZChicmlkZ2VfZGV2KSByZXR1cm5pbmcgdGhlIGV4aXN0aW5nDQogICBub24temVybyBi
cmlkZ2VfbnVtIGJlZm9yZSBjaGVja2luZyBgZWxzZSBpZiAoYnJpZGdlX251bSA+IG1heClgLiBC
ZWNhdXNlDQogICBkc2FfYnJpZGdlX251bV9maW5kKCkgcmV0dXJucyBicmlkZ2UtPm51bSBvbiB0
aGUgKmZpcnN0KiB0cmVlIGluICANCmRzYV90cmVlX2xpc3QNCiAgIHRoYXQgY29udGFpbnMgYnJp
ZGdlX2RldiDigJQgZXZlbiBpZiBicmlkZ2UtPm51bSA9PSAwIOKAlCBhIHN5c3RlbSB3aXRoDQog
ICBkc2FfdHJlZV9saXN0IG9yZGVyZWQgW1RyZWUgMCAobWF4X251bV9icmlkZ2VzPTApLCBUcmVl
IDEgKG1heD0zMSksIFRyZWUgMg0KICAgKG1heD03KV0gd2hlcmUgVHJlZSAwIGpvaW5zIGJyMCBm
aXJzdCBjYXVzZXMgVHJlZSAyJ3MgIA0KZHNhX2JyaWRnZV9udW1fZmluZChicjApDQogICB0byBy
ZXR1cm4gMCBpbnN0ZWFkIG9mIFRyZWUgMSdzIG51bWJlciwgYnlwYXNzaW5nIFBhdGNoIDQvNidz
IGxpbWl0IGNoZWNrICANCmFuZA0KICAgYWxsb2NhdGluZyBhIHNlY29uZCBkaXN0aW5jdCBicmlk
Z2UgbnVtYmVyIGZvciBicjAuIEZpeGluZyAgDQpkc2FfYnJpZGdlX251bV9maW5kKCkNCiAgIHRv
IGNoZWNrIGBpZiAoYnJpZGdlICYmIGJyaWRnZS0+bnVtKWAgZml4ZXMgYm90aCBQYXRjaCA0LzYg
YW5kIFBhdGNoIDYvNi4NCg==
