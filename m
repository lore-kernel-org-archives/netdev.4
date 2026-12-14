Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797280973;
	b=1y1EX6HiQj3pWHEQA9KkRNgYkltUF74M+mibfWNyFS3VVkSf5SoAYvA+BFxobNgXgVpD
	 BS58nIcCc8kwqgNDLzBvOhILPMKp48tmIpY62R8tjTgJnfcoj1HUw1qqroMzeIUDZy9hb
	 dW7TyEQFHMqvoPWh7D+82XUslLM4acSWz1WbTULLdkpD5ZFv4faaeesqfUoRdfz2ev5GO
	 MkOHjzcxrKsXIQKOIRz2I3l6HN5KXIoQkU8h6LSTEjaumxBb9RA3hAhkT0ivfE0VaGr8z
	 CXvcWfUFzJo3fuNvT21fu6pjqF1DWQ6pjlV73u0jAtNckwyqpQ5x8B4ugeNblqkXj/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
	b=GrDJvM0ILUY6OvH558KQxPwah5xlVdF7ZuZehc30m/WaCrjYb1Tdgz8ypJZsE3SxFph3
	 SRMGFxA9U5WRpZGDuXg6HnDTG1KW0PHZG9EpN3/UJiEnDWQRT2Fgu7zjsoLJ2L6jDZQkM
	 X5fq0DRZQTH4irlb+2dhlK2AgvEUUabgDPiQEK5lgKM/K7pZw1iNv1pAkaHKz+F9Sk6dI
	 x64bCi1HcMm3Bpw/vfeHow1eCdMNn9u0KTGbNstznJ74r3aVxsoOD+VclyS/hZEnjxv5c
	 Cr6CFHvkZvXLqZ8xgToX/TsDLgV+tTAy38jJS4oZgjEnO8aq1yxnC50ddELDsfKlA6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2278C606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 20:42:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2278C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuGEW+T8
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so9029b3a.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 12:42:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797280972; cv=none;
        d=google.com; s=arc-20260327;
        b=mOE8McV8GzuoqNSY9sB59KfPhB5o8l5k4Ylwcp0JwkOuIzOqgBXmV+VQbodPIjRnWC
         J5SLDP7CAbGogdT9X8r7nrQTbj+0qQ4euev88/fyFVqDx3PfonhXP4darOjA97Nwgy3l
         B4ZH4EKCAtQA6wV+6egnOveb/22orCQY+PkaA3l3oAbJoTuAsKYe0IVk+cloRJ9r8wJ1
         xJBwc5L5LGb5XbsXzNQZr2PHvr6H+nAdAEfCDz5JD4cqFOm/MJjxYzbl/uHaDy6AEQZN
         7sWXY4NeqOB0YO7eUmvWCr+5ItnEJqMIpC9V/3L7J/kV2oy3/GKaIzXjhOol2mHcGZiO
         mDzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        fh=ZH+kRjVZC5hbu3a8Om8opcuZlAKNIPNCdf0lSz8tQ/o=;
        b=HFoqgezWDlteqkbkJKIxBRH/im6h4bA/xVL1y0qrtuBD3iqTyMYtq6BPu0vXHNkVdW
         0xmkUEhTAcLhZsKw4Ln/3Jn+Q1RBFi6R67IsUyc6IHcWu4NVLq7T3J3LlXqxbh5g7JmR
         f0oM0LbnfBo2TNHZy3P48bFXdjjoPAD23dEf+CFNdj7vmtNrkS7BSC7kWgS2qFaPD8oe
         lhx+IkvYL/MHH9p6l87i70swZgQpV+dvgYC0/vjdY3kzH28o9tuzClZc3Gkb+LE6J7vN
         6/FzQunUhJRS/c8Zf2bx8EiBefa3t4m08wzS5akpL+hVwDZbcPkPMO7kVY7SJfrrvANH
         7JYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797280972; x=1797885772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=KuGEW+T86rg14BwXMBDsYXXU+kV13B+GWywZPzVtfM0dKdxKJ6/QHJSRwSVEjubhhb
         hR/oOZ+mZPSZ9uN/8/Fwg6Ax5/5ecPVXFmJjeiaSqSaf100j+W8VylrOcWGut0gQ82vC
         granVRDEYN4umBuQEZBZXtKYUCHo7/BaTknBraLWPXk3dIBC24H3EWVyOFWD81hPgCnd
         LF0Z9FtJ7CqKXhWv78DH1DEpjaq/WDc76N3C/JC0hIct+Fedtbi97V44ZpwNF9e4YPhj
         02R9W0B8IhY0pFByoLmM2ynewnWXu0XBlgXDmVDbBD5KmQUzqo5P+Pb7hWvbB1xziBxi
         1UhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280972; x=1797885772;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oozpPCOE9pobsSIQvuM527gj9ZCnTXDIait7daluoo8=;
        b=vMk3gDXPBIyKo4XFR3VDnc2K8uar/vA9NcBRtscME/lRhjb5u+ARbuY9nCQmoI4ceM
         M51x/sNZbHDIDuNMt0HYOG5lB55OhMnCXbtyClW6kPJniWHZk+VLWmsHJHOXCZ2SkQND
         RaDV5Qd5Tnfo4g7nH+dF86BexOgmJcc61ACZr7NKwdNSkLC8tWdH5L42KEvcuu+zAU4y
         +GY92YyoIhC2ux93WRRvqfRL5tjD5KSj6QAKhPMgA3KQ3Y2tBFCTr/kx7hmx0YWONzVs
         c2jsEf+nW2UDB1iGp81VXWjkeSIxr6VUxyoEDr6MRpN8wOWHoWwdu/Z3Z3iTBlJNdvhx
         KVGg==
X-Forwarded-Encrypted: i=1; AL+hErHwHXsSGfU+7tE1EnxciRZDwsAR1/SdxXTBYXqJcOonOWAbwzmM6cjDnLxwFlbiMQ77Snfbq+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP81N7C5Nh0ryItvYyizrYjSQyHX3R/pT3n3WCp33BuSGo9e5R
	hv7pspCzxGQH6v8DLZldFT/SzHQ8MHQ2uvRB1iIMsuKBTHz187UKmjtyB0XzsMBQw3b3AX1K8Mh
	bHUJoQ79UyqrRWriMQ0wQ33c/7MZiGF4=
X-Gm-Gg: AZFdTZfsmfwi9zr9kb6LoWbMthH4u2XN0qCEwIEXVb/A/z5PGt5AAv6NCE97WqoWpzR
	E/wgPxIlusoxJ+8mJQlZiRuORAs/Bh87LcEq8JvGxjg6hSkQ2gpsAjZIStfhdmMoQmucOSrhRxI
	pie/NeENpX/9cDp636tu6npbVQvz5AVg0o7IpiHjAQfTI3KsZqg0xBAbhvUtWTCRFpJ4kbT0jKI
	0AP4fRdNnB0xvcVrmQ+Cr3DycB2h5e4qtU9BovozG3PZNkEc+RuokXXcCuCV3k4iXMLA7TWH09c
	LnbrOysgAXuiSlILiiKZ5hWn1q3LVsVPPevPMxzyzyKlMLEQaDrcu+BUkgKgjM2CDNHsTDl6O20
	EEANY9vhNstr0KjPzR7hwuvwl+OsnMUiVX+fbERUXi2Mm6bkG2d/nZA1/y5ujDk+uPqYf9wU744
	KLmFETKalD3Br677KMDp1OW3FFGHTsbF6wmCGvJw==
X-Received: by 2002:a05:6a00:4092:b0:8e2:4cfb:d156 with SMTP id
 d2e1a72fcca58-8e9ea6cd7admr5573841b3a.31.1797280972383; Mon, 14 Dec 2026
 12:42:52 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120035521.2098757-1-pkfxxxing@gmail.com> <20261211022642.347627-1-pkfxxxing@gmail.com>
In-Reply-To: <20261211022642.347627-1-pkfxxxing@gmail.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Mon, 14 Dec 2026 15:42:41 -0500
X-Gm-Features: Aa3M54qlhTBAK8Z3U4J8gVkdCR_e7i0usE-qesKoC7Lv__8vZpbatR1YWqN75ig
Message-ID: <CADvbK_eB-PFsfkXxnaGFJJT2DvH7bwQ57xzSafps_dEFSb62TQ@mail.gmail.com>
Subject: Re: [PATCH net v4] sctp: fix use-after-free after association migration
To: Yong Liu <pkfxxxing@gmail.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 9:27=E2=80=AFPM Yong Liu <pkfxxxing@gmail.com> wrot=
e:
>
> Hi,
>
> A gentle ping on this fix. Xin has acked v4. Is there anything else I
> should address before it can be applied to net?
>

I noticed that the patch is still marked as 'New' in Patchwork.You can wait
another two days. If there is no progress by then,feel free to repost it
with my ACK.

Thanks.
