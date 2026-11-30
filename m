Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060433;
	b=Kt+zyla1fmuIWOr9BNm9UsF9I28S64824fMjxUNRvjyiYC2EH56SkZK4xiHeGaVwwoMA
	 9lVT/o/F1lt7BYnI5/DvTT6mH5iEyOf1nj5LtTyoQr1XP/PkbqyQJu3aNfDiN2v0BD9Xi
	 tKMFC5r84seaBOUzYDJmmR+WJ8Enno3guExeoAA7FTf8pLtnLe5YgiV/tRY1w0NBiUd/C
	 pb+0ZkdonDgIRqHcXvUEEW2sTy7syinJbJtynnLsO5Dg8E/kkWv8sOdojVIw3U69qAeKk
	 5ntyiKkUzYuKWGpdUsnMKWbgi2XJp+uzmK8N4yVV+PhFRS6BVCBF6+3Khf0UbVJcNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
	b=vYloQuttsYfWmLBofFiN+zEh+VjTLdP64YQKvCX2HcFaZiZZdNFwj3DrOTIEyK4qbvoY
	 3J22V49B5cYWZhxnI7yfO985YxW+HuaEfcQ+ocwLjKIT8CBOqZUFjLaiORA08PW0+TsaM
	 PHMiDX9ay4wh4SCt79RGyr4auJWvZz7+rv0IKaNrTz8Srd8/iqd7ut2A+sUOIXNG3YpNo
	 3YaOZJtR7eks1Ltq9oorWSehRpEzX+u7sCOM+lFYB9tphM4JzFSM8McEWwgrZkNx3VX0y
	 ZT/v4Ypn6kkrgT5xf2Riod0nJatwwldCpxm2rf1+bwe26O0e9xmCYKcPWjYfQwJfYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47E4606A32A
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 17:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47E4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Syie7fdZ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so105029965e9.3
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 09:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796060431; x=1796665231; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=Syie7fdZs2DAGj0nqhx4DJJTCQzhFkUlHTZuXy8fy6XiDtX3H/J1ETFz2iZHOdWQ14
         KcVIalbpAUT1w8sWZI5JkHWV7ulUC4oRsjPBuz+ojQTNEl9KI6PsMnh7FlD2E+LiHG+a
         NqInz3WBUzlsxtctY6+fIlnUOc3PTcQ3p5RgSigbDHIj8Xwls67F+YycGsSK75JaENny
         TzOO2wA7/6n3ytf5x1k+ZgLXnTrk7ZRmWGn7PxMUwJEWBAGS9nO43cHJhwxOfAOQ1DqY
         LTIDDa81B2zXc6RHbB5Syud+8zEDHX4u4STS0U/T75OF0aszmANtPjjZzb9EceAP1PTM
         uXAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060431; x=1796665231;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEXP+2OQmCsvlwiOjXo4zj+/IfN6xvvsLAriaFptYII=;
        b=khIsb9B7jXx++Mj7/LrrSJOtwbdJQkvImZvtt9ElKgypcqV4ICXk81uDl0cNwBGaDN
         KYC2ZsGio1QdQblGrWl+lptDkq//wVw/Rd0ftbHs3rJLDwUZ0NHQDiRGtkLfjKOIL4D8
         PooddDniIpkfznWsZGhkeIqzutg39oUdB/mmdd+EggvGv8ETmUetXvFXUmZQGfQcxUi4
         XOWJeRgM9oFZ2ygrNeNQlaC68a/O+uSvOuTqgSpOMXvP/kflYwHK2spZlIJBJblU3EMb
         ds1WU2LkignaKhCQ/lZDUrQ5CeRFcRD5/EaFx4TRUTJnFEmf0IiJzZWWCrZ94gjG6rta
         DMqg==
X-Forwarded-Encrypted: i=1; AL+hErG4MsqgQ98X88NT3PWOtMnMgrm7PnDWRjpCso9gOE8pjO3Oe3SfNpBajC2uSAiyO4Vex5c4dNg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dspn6BrEc4QvpJgLljMeCpPvmg46Zm8xUKheRqbr60s6dzD/t
	bQOj740isQlLEwIv48iPPFTdNCxxvR2/Zcr1uouXVcgPm4lg8zpsBaCkJJd48X+Kx/o=
X-Gm-Gg: AZFdTZfTFNRr6iQGVCypVhuV6wVM+p4REwcB2FfKcGnzTMJ2MwFm8oYs+iCSP0mEAwr
	fyuYwEcoHkbzjTT+923iUVDPyZHQhsl91A3Rz0lXFRrwc70ynnYiWlSQS5U8cJvDyIsA8NCOa1w
	t0slY/ZoZTX9YjB7MgPeCxavAVpBak+dO3YcrE4ngWQioCq0yWbK+EfbUohupNHL3ONiwjrEFoz
	TXA9IWDpcapZ8wTkHYBFf+K/PZMMoy5BaTR+ZeS9dsn8wOE+xfEjg2UBE9hRtkqzd6WCzNonDrZ
	N5ByHRo2f/Tp5KuvX1aA2QXIzVePzWsDVSJBYRZF98/td6k/tJrYDTbZZUNrCn+7NkO1Rh98IP+
	q+25SXcvxjajC2OLsFoSakxAw833r1jYtQmCq72Awg1xt/yqzlhlCKMjkuRSMLnOPGoEh9JCSSi
	QBkYlg4uK3hk2M1VkX53hWY3VvtyiIvNSP7PNnpCju0j9gU1Ftmc78mHiq9UxkBbFGzsCgMxp+3
	dwNUfGE8/hCiaoCcnv0UQPZATq4TkImyCF4s20QMj3Djz14YuTC7PFP4OaoGtnF+te2jySdVGDv
	Or7BocB8EmmEk+AFU5I1qWcbgQM4e/y6X1PpIt9jF33o5fwv87K8oiuhZS7waFHIESDyVZFposo
	00mWKgc7T9ru7AnQp
X-Received: by 2002:a05:600c:b85:b0:4a1:f720:74cd with SMTP id 5b1f17b1804b1-4bb8892ca5amr686724355e9.24.1796060431046;
        Mon, 30 Nov 2026 09:40:31 -0800 (PST)
Received: from localhost (p200300f65f125a08442a8896ffafbf0f.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:442a:8896:ffaf:bf0f])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bb884b39b6sm879800775e9.12.2026.11.30.09.40.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:40:30 -0800 (PST)
Date: Mon, 30 Nov 2026 18:40:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kvm@vger.kernel.org, 
	virtualization@lists.linux-foundation.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	david@kernel.org, elb12345@hotmail.co.uk, eperezma@redhat.com, francesco@valla.it, 
	gubin@cmss.chinamobile.com, jasowangio@gmail.com, jhubbard@nvidia.com, 
	karthiproffesional@gmail.com, michael.christie@oracle.com, oss.patchbox@gmail.com, 
	sashiko-bot@kernel.org, shakeel.butt@linux.dev, shunsheng1218@gmail.com, 
	stjepan.poljak@gmail.com, syzbot+0f659760bac1ecb01812@syzkaller.appspotmail.com, 
	virtualization@lists.linux.dev, yigejiang86@gmail.com, zhaimingbing@cmss.chinamobile.com, 
	zhaoguohan@kylinos.cn
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
Message-ID: <aw20CBoztBUHo2O-@monoceros>
References: <20261130105008-mutt-send-email-mst@kernel.org>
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
	protocol="application/pgp-signature"; boundary="vh3zhuhpbt7durcn"
Content-Disposition: inline
In-Reply-To: <20261130105008-mutt-send-email-mst@kernel.org>


--vh3zhuhpbt7durcn
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [GIT PULL] vhost,virtio: fixes, tests
MIME-Version: 1.0

Hello,

On Mon, Nov 30, 2026 at 10:50:08AM -0500, Michael S. Tsirkin wrote:
> Sadly, a bunch of issues still left. Working on testing and merging.
> Notably vduse is still borken, and v3 of a fix just landed in my
> inbox today (/facepalm). Doesn't seem prudent to rush it in, though.
> [...]
> Uwe Kleine-K=F6nig (The Capable Hub) (1):
>       virtio-pci: Drop inclusion of <linux/mod_devicetable.h>

While I appreciate that my patch goes in, I'd expected it to be merge
window material and not go in this late in the stabilization phase. So
if you respin before Linus pulls for further fixes, feel free to drop my
patch. (But then please schedule it for the next merge window :-)

Best regards
Uwe

--vh3zhuhpbt7durcn
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNtQoACgkQj4D7WH0S
/k5uTAf9HLjTl73tvN0lzsqLISGnk7gOT/o5x9xJczJE/xJWJRYuRv8kKFnoFugT
NMypzr6czofUotzCmIQaICxLCmJpErb5/z+9w0QJ4Debrtbjl055YsiiJzxRGgcB
AdFBboTuGCPI78a8YJp59vi38fwGaXt2DKaGj09H5E04jMjIQl/DbE3mycgehMJt
zibhxtHgksEFJ55l4jbHhtSgoT3FoNukikJu4qn+uC2vruhv5pUg1AICO7wEzNIq
y65j9kF+n5qI1o/Nm4sKbxmpl3OYERD5hthM2+tRv42YaqMGLFYY6ty3DVxXHcQQ
HmdwU2oUM9lEkiN4Sef96k6W01p73A==
=aFay
-----END PGP SIGNATURE-----

--vh3zhuhpbt7durcn--
