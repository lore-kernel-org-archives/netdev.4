Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414135;
	b=XyBUlvyJx7RBXNrRl329bTQY1PizqREIeNwfDsDVqxXNCtzYaLVxxAN5Zb0hYgUifhJk
	 h94km3u9EqOZVsn2E9Fxu6tNPbt/02nW6ITTlgeUaGyr94DeZVR7oDgraa1aghr87C6q0
	 PLQKg7NSvfaTrUIoqZSV/gU40FAGidiRzxbZnnMLyLQ6wHJyIgHTvl197dGCf+yggGqtC
	 aOferhTvu0DFZTuKDl81IWbgPCqMgVgW57BCPzhEquJHVFlnXWi34Rosf9VfSpbmZ2uAs
	 qMQaXPRFc7wIJoP/VrQRHRTr5ZNZ087G5fwcQsAEi3nyctZr8RIma10uaM2Z0n/cv6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
	b=5JRhEgiLksZsDmc0p9u1nygYWDPtnG3Qoz1qcYDpHgmELgKWso440tMSmwIFdO/vW8xz
	 UBi9PFyhFYCF2UUcPADqNcNOobUVJXsx3w8AWHVM2RUieeXhMGjglTmASlebK4Sn5097j
	 B6uMi1KXsdxN8x8kpoDij51aWZai8C3Zbh242afzjwtXffJCvOEY3D9iyZWK7n9uCQHum
	 i6QGd0SrPwL+w5w1lC3M/7nBHiUYftQRzCCQ0CAbs2Sb98Z7vvnBN0GZmcQ5QRo/kAn/r
	 2fEug9yhKiCCDHYwsKRJ0EVqDOpdqrWzGz6xKQbHVj2gJyav4DxvE6p2a8BtTJeaTiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41540606A332
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41540606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iv0fnDO6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso43312065e9.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 15:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798414132; x=1799018932; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=iv0fnDO6nWqlzxf2nJT72xJ8AENP99dVNVb7kDZO4CzcF8SgUXEKO9IgfH0U98BeJE
         Lq2Gy4eQ0GTHF2T+Ih2sPRUlKniES6i4QzeXeca3P3v5hgSpXc/6pk1nEF+iDzfo2WPX
         hl0jBalN75q6WeVWG+G7ViDOj69v6tEQVYgR7csMnNYQFWG9MwqNrmmPSCxsYsvxrVVm
         NyVSHHGbJG/KxccMdiQ/EXIsBEQhcvMvRR3XEXRYxgT7eZerYbi1++h/yAja992llljV
         /o0+qm6NLwJbYsyLaKLEO8Vw+X2Z6OScfezx4RbA/6yJgRRZB6lqZvGhfbYPkEf3oROP
         BXEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414132; x=1799018932;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mqj/zLqo+jgkpERoybbPHr1EeBZfS/BeEZnGfz4zVLE=;
        b=cgh4uVTVld6P+7fXyWqlK8rZd2ceGvanxty/N1U7iYDJhl4+ZA7NgGkWivIcN1xt2P
         vVQ3srUIHe7P4g2+1VmBi0FcnjaEtbwjJvO3yBKD4ckZMXRkQB69/2V7deQEVi3bCjPp
         mfDsJ9yODI15USQuVc50n5iwey2ehDJoHigApkKTkdRh5jrffolzD4FctK2pFUyszOGC
         BVKVMqDnPoth46NIf8C0BqyMLOha3i1HtiCLYEu6Z9JT5B00Gy2dk5qG6ldNT4EYWq+5
         +2LSLj0f+BPZN8U0pdZJlzt7f2dwGfSEhQQY2VIoHFpJOrGYlv83+mqtB3c/OdNDDyU4
         QtvQ==
X-Forwarded-Encrypted: i=1; AL+hErHMGMTy4NM8srQIbKb98WHdHn9+CiQGhDriTleOjg3ebd1Xu5EkoR3Uqy4tDfPq8cYBDJFKUPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZCrDaTd8YnHNfifFNEtCMlR9pzegr3SjBd3NqHgIfjUvvEDxt
	C6HANKX7ZFkvctsIOjZ+BafNJ7aJWZHhCikBmuSqy6ohptyDOOHG4Y4DggXiU5YV8Jw=
X-Gm-Gg: AZFdTZcOJkFQyTvbBrRuox7RzWO8QfjCOBA9wftwtOUArNeFuPbFmEPqAKidYnGlUx7
	5Ylni3G2yneBPLLPxx9iLZ7KAOY10INJksr1lJP7bVv59ImHz1siNKG1MqVG+uX/nernSPpLCg1
	/TCuaUXOEbJKa62IQe8HR7orwJh0f4mCy/Gsf2yNt+ioPBarPH2YhBNXrGR3bQDj7pDZP4uSbim
	9GlJ7S/s4jTC1YeYRe1t5sDFzPk0l4+UaRkwi/xYMbQsA31YsWLj4PCvdzs3LmCV3/wHXMUTlup
	VRdjgC6+WhpZSUQExs2Q3V+XOLLy6h98wllWmn0eB8ZHLr+wM/6ekPX6CCeRKPhvLpNiP7DQAR8
	YrmMxstElQRmvsIy6Rof1cDLAphrJ1QTyCDLu2K6OYFKkpnSYzHg3pbCq1ywBb+d0AOl0cV5ggE
	f1yGtzmiD7cMF/gFaLE3h30NHGgv4CHUbSH3Xo/MK2/IOateFC9eAc8P26hV75sIT3bAA6VPEU1
	ohFNM7VyMAs7GRpAAOGbAI0ILkHOhV7SsT0SqL/myj8hCCWgeWaPVqyvzXxJPvEeYLWYD+poNp6
	YtAbj4Qd4C/sQ4lDpOQTVZaN+8NtwZHyTensGlSe9vKXpU9lvRGnB7ja
X-Received: by 2002:a05:600c:3110:b0:4bd:c0fe:61e4 with SMTP id 5b1f17b1804b1-4bdcf8c940cmr321719065e9.17.1798414132459;
        Sun, 27 Dec 2026 15:28:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f95dcsm679831845e9.7.2026.12.27.15.28.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:28:51 -0800 (PST)
Date: Mon, 28 Dec 2026 00:28:48 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>
Cc: gregkh@linuxfoundation.org, rafael@kernel.org, johan@kernel.org, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	broonie@kernel.org, geert+renesas@glider.be, linusw@kernel.org, brgl@kernel.org, 
	vishal.l.verma@intel.com, dave.jiang@intel.com, alison.schofield@intel.com, 
	iweiny@kernel.org, mst@redhat.com, jasowangio@gmail.com, eperezma@redhat.com, 
	xuanzhuo@linux.alibaba.com, jgross@suse.com, sstabellini@kernel.org, 
	oleksandr_tyshchenko@epam.com, baohua@kernel.org, xiaqinxin@huawei.com, 
	m.szyprowski@samsung.com, robin.murphy@arm.com, driver-core@lists.linux.dev, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org, 
	linux-gpio@vger.kernel.org, nvdimm@lists.linux.dev, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, xen-devel@lists.xenproject.org, 
	iommu@lists.linux.dev
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
Message-ID: <azGentFhSLAJfC2u@monoceros>
References: <20261220231616.2142382-1-dakr@kernel.org>
 <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="j26xmhfaemxtynzb"
Content-Disposition: inline
In-Reply-To: <DNVV9X7WZIU1.4SYI66MRLLBG@kernel.org>


--j26xmhfaemxtynzb
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 00/10] driver core: Follow-up fixes for driver_override
MIME-Version: 1.0

Hello Danilo,

On Sun, Dec 27, 2026 at 11:26:24PM +0100, Danilo Krummrich wrote:
> On Mon Dec 21, 2026 at 12:15 AM CET, Danilo Krummrich wrote:
> >   driver core: fix allow_driver_override in the workaround comment
> >   docs: driver-model: document driver_override restrictions
> >   nvdimm: ramdax: Allow untainted use of driver_override
> >   gpio: aggregator: Allow untainted use of driver_override
> >   bus: simple-pm-bus: Allow untainted use of driver_override
> >   vdpa: Allow untainted use of driver_override
> >   xen/pciback: Allow untainted use of driver_override
> >   dma-mapping: benchmark: Allow untainted use of driver_override
> >   driver core: Add device_driver_override_excludes()
> >   spi: Fix driver matching for devices created via new_device
>=20
> I'd like to include this in a -fixes PR to Linus before -rc1, please let =
me know
> if there are any concerns.

I didn't review the individual drivers in detail, but on a quick glance
they all seem reasonable. I wonder how you found those.

Acked-by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>

Thanks for cleaning up behind me
Uwe

--j26xmhfaemxtynzb
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsxnywACgkQj4D7WH0S
/k4f1ggAoC9dnuiuePZB2XhwQBFNFsKm/FaQX7PZkLSunESW9i2PY9o4wKRg0CPS
nv374b3YqjFUiUyfm2G6BGi+C7z7cYwBg+/LrEIE1LS4xPUx3zeXA1Xq81X54zr+
nvcL4VWl4RickU9PF1RtCbPfKnNSElJBVw/PM2wYZ6rwQyoDhG0Lv27LtFbWDV3e
kBe/80426VymlyLkYPY7VpCY1blBeDfUxAgPMk5eN9f6L/WCRBjR+wRVvsJraYeG
ls2sS9Oic2BVgylzcuoTMYp5bItLKARYAN8+2ZTF9HnNTUyNTF7rYiqrB6bcSG6x
8gq3PmT8eacfRWSbFDWRbMh9MK2g8w==
=GZ3Q
-----END PGP SIGNATURE-----

--j26xmhfaemxtynzb--
