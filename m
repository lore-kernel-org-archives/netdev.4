Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796566868;
	b=WBMRwqDOKJPuRa6VqiC44KpvMA4hMK0FrtAAvZmIDOPjpNekXmV/9Fd3VGAhGHIu9IQ3
	 DxeGn7Tm6jhP4FW9Yi0x91rHMMQuM8xRe6UrK+eRw3lLORvkrSnASsj2jCHzv9GueNDxV
	 AcCE3JjWGAEb8U01388I5kmdu1hD6vCgvUVxwyW+MMTjMJoAhSqceICK7+7b8hrhx1yZt
	 Yf9PmD7RZsGHqlkbviIPYEESvJsdBbKXNV3o7CSrXOt5/X0K0KC/FxjxTaAs0B/TpKzZi
	 3Ye18H0KZFmwR7ckWI+b5LHOxbeqpu76pv2Rv4uUMK0gMVfCs4gcUkjp/OnlYH0s1jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796566868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
	b=rsehkKzyr4g4Yg/FcpUiWXSTPBoBxJcRfr8kBfDZpfmtVurYHmPHgZx63VI60URoH0qM
	 +kORuyH0Q+LMEjsn5mCn6SIG0mwmZ6W1FdBJ6oWstJVWYA8wIjielz8Ch6KmN98QA7L6e
	 edf7b5Hypos8I1v4RQx27Hvw7dgO1+qn9uKWbUiZ40WgCrJsXfxTW0FUQqOFV7iNyy2zM
	 rJg3pimb7gVyGBvSjHpF+hk5PTQvNONdFgo1mryUhY1kawq1A7F4A8XLbDmpJX+dvulVs
	 R85Ytpqxl0VILo4FjRkp2c2x3T6HIh0GTTpYUoxs1SLrmJojQXlzEAByJtBIw182bgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6ueIJLX;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC0DA606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 14:21:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC0DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6ueIJLX
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-949b0d32315so192492185a.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 06:21:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796566867; x=1797171667; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
        b=N6ueIJLXlTRqcCM9rE+R8UajbwFcArHRDOSMi8C9gApYs1H8Gd0a5BONrI0ODiGAHP
         U8vP862Egl+Pt5pQLgZUg7XygSR2cP6AQDjvVZeX0Knm6Q7vdArVrNRZiAGGMOcNJcvL
         S+TsJgD4jwJ7zEnw9eB7zCM7+BaRUg2mIPdXCZzdM3wuOOMBvuAtqUKCvYGgbGNo919Q
         Q9LouJhH+1EXf5I0sk0odBTzREuIEMlmcZt8hdf9c4nnuGoH9xIf5I+ALTZOuKwnQkNH
         H2Mkdfcre2Gax4Vlc1GpQbLzRt/Xmo6CCvsCUKvEfhF8rrcNkzA3twceMnX0IgCRXL71
         KTOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796566867; x=1797171667;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2QGHvO1Szt6VQhQxthbx4slXLgC0SNZ43fc6A/JasI=;
        b=QnYwOK2WTOiSXBHWBQpcgLAhhLW1oH/mU35YMeDXuYBcRe5c8Zzl6l3/Cj/eXt8clL
         U0pW3fTFT1dGd/Tx7dMSfrJy2mJWdAQ+VP/VOEKoFxcuOYJ/08Iw753f1rALDcpxZ5Ls
         jXHI7Fk5A1/ru2ccHXKSUsLY60HYMqSKrHWJk9Q9upOyKLtDTb1OCPCZ4BFljDJmhMTZ
         AOwVXW08YAJSScgcVPIimvHwaUBaJxSM+4y2VVNwiR+064016eFJfJkzUaxvJvdU5NVy
         4ftOr4cE09g9SAZdnwpVXOZ9Ned+Bi9EBsmSCU5VNrnT8Vrd2jp/o0ME1vRESApEh9je
         YLzQ==
X-Forwarded-Encrypted: i=1; AL+hErEKdn1E7fvQ+gBCiqv+Hy03CzTbPWF+D9RWHNO388XjUQa6REOWdXEfG65GhAUhLqYyfjkvybg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DtpVpFXwza7dd0iN06HhsKduu+yc4NPtQ3qebFPVsWjysLB+w
	1KK4T7Rz6Cd88Yn4XLSdSGaZlwTHsAE+IC40McWvNErJpXrftezeu2I3
X-Gm-Gg: AZFdTZezDUvdburbz1RduKyBFmgGzdgenirxQ7hPvDmTsQ0Plq5qV9NRgucLc6xhd9k
	rk31WxzrTd7m/uxgf4KsZeENb+sRD3LkT4yNDjp/oUwHwca3T++uGBtIbYd5fWgWVP0N6RqtIcr
	5n1LJUeTaHCBn0+sVGTiq38kimVWdKzCWLDS0MfxPjr2WzU0jw2CG3cma7Ft5rF07MWGH2wgJj9
	NPeDP3b2//zwf5CG16lyMufQJZzrGqvEcRI5Rs77NgRITnHj40kGZDYy6pEKPRPasqllnaFEt9I
	2SUxCa5rLB5lVfX5K6yNGKykovqsIhTD7yXJ9eS1IHiS4G0VzP9fBygRssfE3YyVPJiRQkRdIeK
	AuL2/T3C5pE/6sJTkfI9jgiMi3FmUFkItsB00ARpP5M+FqQYu8mewpWtZv5XVTYY9gEwvFofxeX
	DBsLbGEwZjDUuLsdr8sTDZ3bM9v2vjQROak73+S6Zbb99oDJ46UIKrUviCYTKus/9P8NLpuo2Nt
	XBi7Mwn3QIA8leXgD119OmlQTOW1ga5iuQRQIAhMuCMAcUPz4w/++0PdNC5rnXOf8shGDoUR71P
	E3QNM7PG+pXEYOm+WdL+MhrOmOAK+JZiO2nKxTLQVjthIC8UActy8jaKDW4=
X-Received: by 2002:a05:620a:4809:b0:93e:95ce:539c with SMTP id af79cd13be357-94a8268dc3emr1116788385a.2.1796566866623;
        Sun, 06 Dec 2026 06:21:06 -0800 (PST)
Received: from houminxi ([61.170.224.81])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47d6f9sm700965585a.10.2026.12.06.06.21.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:21:06 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: aconole@redhat.com
Cc: netdev-bot+sashiko@kernel.org,
	netdev@vger.kernel.org,
	echaudro@redhat.com,
	i.maximets@ovn.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	dev@openvswitch.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v3 3/4] selftests: openvswitch: add missing docstrings in ovs-dpctl.py
Date: Sun,  6 Dec 2026 09:20:49 -0500
Message-ID: <20261206141541.pylint-v3-reply-1-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <f7t33vhm264.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
References: <20260908171859.1967327-4-houminxi@gmail.com> <178906092280.219967.16432524038911632507@kernel.org> <f7t33vhm264.fsf@aconole-thinkpadt14gen4.rmtusnh.csb>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Aaron,

I updated this in the v4 draft.

The docstring now reads:

    """Print datapath statistics and attached vports."""

print_ovsdp_full() reports datapath statistics and attached vports. It
does not enumerate flows; flow enumeration remains in OvsFlow.dump() for
the dump subcommand.

No code behavior is changed by this adjustment.
