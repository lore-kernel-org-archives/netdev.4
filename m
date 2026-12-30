Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635182;
	b=fo6TuFaWQjodMNyeqBFXNttOgRf9x6zWN6FWgY8OeNfi1JlOPLL/pOSHGveThEefX4H3
	 u/1V7cicSs7dbIV1Mm8m+CGiGHsaV814TvHJ0NsmMFgAfOQWqgPNRVm5w0tXfz2doQ+zX
	 9YesBD2D03x0Z1ihqArFZTWO8eR1VwYWP/czwEEFWiWGzYWqhNXk+vxRsQo+ByFr3dz6x
	 TzuuEmNbyP/wB5odA//v+88q1voL4yj9osiTHWyHloQqheqV6mXBFFPPScclx75qqTTHI
	 Ccr2Icx+Y4GNB3n1okcSHL+qmTSycco9C3Yzr28GIK/fKFiMFxv/Vvnrz89bxNTQRVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
	b=vyrFkYN7M0zEDlyGVO4iu30jABJdDfucLU5NRscdNZ6rWLEfCAkA61NphJ2TDYCl2AmI
	 oFf9CYx8RWLxeHOAN4+EgTj6hs2HXaHlkuI0EFfumoxPM2prD8MLQgkdkbQzeCjY6iB3n
	 C3ctqfdyiz62E4hxCB/OLPJGO+gC9XBKYTldfXmVljrII5Fhqwa0Y6c4mw5cnndwEEW8T
	 GqVfNi+mcMWN/IavUHJiOLqKFXvVhJgDKIPFxYtn99qlrPgVIeOHIM7dxNCgtVVh0Sitr
	 4Yc/zbUV4lArYquiT/nWyxK+YWENEZB5eXS8lPDuxN3rkwKLbilAU1UTgekhgs9amsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A157B606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A157B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHrHOTtI
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3bd05d202b8so3820a91.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 04:53:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798635181; x=1799239981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=XHrHOTtIfUxG9xIYcyOoHkgz96tCmY7P+oB9TM3JLQ8njBiwpRa2e5F5puWbSd0w5y
         LiyGZyIkEwESd28YtkvRJOa5464mfRcELljzRFm5Vpz9Gf3yn/I86W8tiEZMuxJYGIzZ
         mBgiXEznHByqdk1+DWsDxmkRgsYK3PiM2q5G0u/32yc8SIwbgO1CrJNFRK9TzhwKTyEP
         VbfRDXKpX97KAt0LtxqtpCnlh/xi54MHZ+ojT06HN9H8w2c0DuFtn7G+xSG9/4OYUhdi
         6HamBo0Wo9ao5SU2thyRukj6Uqs1RrIayz1FahgzVD8wFnfx5iCZifo9F9/u3Lnw5bMp
         yy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635181; x=1799239981;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ps9tr1YkSh0uum0Uu7hm1TRA3UbWhN6rIRCUWFa1yAE=;
        b=tgZxSpF9wsRe/72gz7lZnmwt6HdTc7dU7yxjH8bj4bqIx9ZO1E9DclXRArIMuxkEnL
         pflbm0I0fRr8xTcGPbL/flITcdB4nOYwap4enATAlQ04vl+5kmA2YE8Tiy5RmHNN8hrI
         o1/G3nQSWDCD5ILUAkl9s7Kbfu8OoL6KH5AtLYlCygpETcdquHgg2CKsO2qY2xgzJn9U
         VHRfKQqy6KJpl1yssTrBtgY0L7sT3aJqt2Y54KwOdGONt+gPBNkp+SP03ntnvmwd/cmO
         snKdWO5IM5DXI439aqd/Zof7+OcDFRr3KezbH6c/SyEJ18qgrPtBqY0gb+PLt6wW9+di
         b3Rw==
X-Forwarded-Encrypted: i=1; AL+hErGTn0Wc99fwQB6DnBw4WXa7JkCqBoSCQR3Ej0QCjMSSG5fMbt5DK4UcXwHS/GRcRRpALwgrmVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uExMYYftd/NP41UId2n1000UtI1k21V5KU7wVtKWkGhdLpn0Eb/
	M3zcJsyw16RcntTjW18d0A0x7d4AjZrtaS757Sm7ZzlSZ3QBjCyp4Ev2
X-Gm-Gg: AZFdTZcWUTjnMnayt6rOG9P1OXG5cjg5kxzBpw+gpLsBAkVyQ6B0iJ+ikSk8VKc2JHr
	tDva1kwfWdzEZsFxOi26ql7uPzlfsFRPQCBjQpu0BTvS/ZLY+oeWTCAIYiEMBDf/mqktlZ2KAqP
	fiCzsmrb9j68CE7IKBHTQ+zCifVNlYIGDG/LWgLBerOOinApPSimk//+bdNPEEMOrl98c191UYw
	KgJocgLvW1xSwq7tPWZlegJVoXWN0yftlK9SnQqNOr5B5EXohS0xTeHP0TAaDXNgLDFdOWTEPNW
	7guQZwdGgvkL4iPzjhYsXCrJIxSPoduei9Jdtm+6r59A0MKEns+ykANN1QOULsbUSYs458M0YYX
	3G59POHd+QaKIRvn/kPh+v+xqUIuMCi+YyJzUrsddN9boKpvMau7XUvHh0PW+jJIFBXhwXXVPXW
	FJWkbWIXCfE88tBR7/TslYdJDUkp4kQla/5bd3CoNWk7txo0XxaLDWbT1DvQcxl0zpYLa7gm5Rc
	TDhhTl0APlPBlXJAKkwfsnO7yM0eVYqqXYOsNskDO7m3oyKVBs0ZuZk32l3t80cWXCibSyla6FH
	UUAuBiN49WLMqrNaW9uqpubASkAZV+ezTQWYIDNM1HDO/R35IoRiM4QVhrU=
X-Received: by 2002:a17:90b:3c83:b0:3b4:9d6:5be3 with SMTP id 98e67ed59e1d1-3bbbb48d68bmr21348560a91.11.1798635180983;
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm52510238a91.15.2026.12.30.04.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:53:00 -0800 (PST)
From: Haocheng Yu <l1za0.sec@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	dev@openvswitch.org,
	linux-kernel@vger.kernel.org,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Wed, 30 Dec 2026 20:52:49 +0800
Message-Id: <20261230125249.4083194-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261229173856.55fd25f2@kernel.org>
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <20261229173856.55fd25f2@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 05:38:56PM -0800, Jakub Kicinski wrote:
> The issue Sashiko complains about looks real / unintentional.
> Can you try to address it or at least explain it away in the commit msg?

Yes, I agree that this is a real inconsistency rather than a false
positive. The serializer change alone leaves match_validate() using the
old type-only test, so a nonzero-code NS/NA key cannot be round-tripped
and the ND/CT_ORIG_TUPLE_IPV6 mask rules disagree with key extraction.

I sent v3 which addresses this in three parts. The serializer and
match_validate() now both use sw_flow_key_is_nd(), so ND is required,
allowed in a mask, and treated as overlapping CT_ORIG_TUPLE_IPV6 only for
code-zero ND keys. An ND mask is now accepted only when both the type and
the code are matched exactly; otherwise a wildcarded code can still let
the mask inspect the ND/ct_orig union for nonzero-code packets. I also
zero-initialize the packet key in ovs_vport_receive() so stale union
bytes cannot be consumed by masked lookup.

I extended the QEMU test to exercise OVS_FLOW_CMD_NEW, GET and DEL
without a UFID. The v3 kernel passed all 12 checks in three fresh boots:
a code-1 flow without ND installs, looks up and deletes; code-1 keys with
ND and ND masks with wildcarded code are rejected; a code-0 NS with ND
still works; and a code-1 key with a CT_ORIG_TUPLE_IPV6 mask is accepted.
The same test against v2 fails the nonzero-code flow installation and CT
original tuple cases, and still accepts the wildcard-code ND mask.

Thanks,
Haocheng, Yihe

pw-bot: cr
