Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333248;
	b=xbUmSXKAFaQVuNqDI+wy+nb5cssa5jzSj+VR1pCBobhBhFg7i6FyE/UkA+WNVLVgMj84
	 f8Q6Q8nFhf7hUOaRzN2i3y/s14zQX7jn57kzbSycXTS2kIdEy9/pf0XJd11ZvgXrLI0ii
	 evZescapFSgq6HjN0QWQFYH197V4gazS1RDyiztwga3lmppCtaQAvDlUq8MjaCRTl0xAD
	 74+cOy8QyItyAsmyCyALFkH880HyOr6C/5aLDorqOf81TsNldDGC2QKlV6KLteqsk78ti
	 TYKyO8CKJcpXffX4FBTe0uOtBjaYneCUsAcY6bMoNHReUbEOtCBhcnuLVznQZ/mi6fA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1q3HOBCXADHvSlE+rGLwY+JI0OAHP1LadiwKDFWwgfk=;
	b=E6KFe4kzufWW3M7T5PlYLUBN310BO2h6S1K0cp3hM9jX7Lzsu7PNH1ScqMRxkkAlxa6T
	 dG1lQxD+4v/q2xH5IFKI4dDyD/ED0+6BCZxqSiUV/GCQWhpQ9IxybRi1+SVpqoF6GhXim
	 OjX/qNTYjRecXSnHbY5c0krjkJRK3w9DCorqvPEgVI7xewGkY8moje4voATBjcF3L0eNG
	 EgCwLRVL5rk9vVzj3FcokH/mITOjqW64ncdUm/gEY78pAgqNRLSmyDaFXzIeLB1LdiJO+
	 ucXqm1+8A1hAai2vPcRRIHt8795Orys7VFHsZS6YDs+7WtyHN4BlNfIflEoPKxjMXMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVHysB7F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9B0606A31D
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE9B0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hVHysB7F
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so521906f8f.1
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 03:14:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797333246; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwxXjqychsmSyG+KdmCg+MXnhmEhHnoAG1HJKb2R2cAD1uAKbrxBYS0I4Y40M3vw+n
         oETU1iTNWA4qS4KSQmnjs5jgB0YJmFXnhlRLXVDFyph/UDMxb14XbJ6De5PAifHCyASF
         CxAMNLgi5VqlOJug/D4LI8yCOPOGKhlhPDLTx05QWaQSxcKZDGjrb/nTYMRCQRDSU7Il
         QYa/WKximOBdulMBO9c5GAFudnRBAhdSRcQlIOSwDRTdeuyfuLY22Y+NYqKhBE3hRntj
         s+1Dc5rQtmfZnQuBL5kZ12DJ5wSV4H58qxCwOgKX+HjbzCkZcDEg2BaNrEckOxz1uGBA
         WzbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1q3HOBCXADHvSlE+rGLwY+JI0OAHP1LadiwKDFWwgfk=;
        fh=47Fk+58/o2XV+h8iwPvDmmCIgwIAqywrWzM4WHEwgvg=;
        b=Qi/H9dfBU4fp59x0tzOMqCPVHFl07PuegfFggZMKwLbJ/Jbtp6/1/Pb2AWqsD/00p1
         0VHKBs0NsQLRL/qC8fHhL0TKY5zV4SxqG7FmJxFBEiZVeWcSZuJfypv5/xie7kCer1CX
         4K9fBO/vpHlrtR3GwfGzuqpOT1UoD/fPK28UkJqzg7ORiWFux8e5jjuNvQEHC2+zkjrc
         RwRvNU0SrodsQImrY7rLmm76sebQYpejRbp27zTmSdpOsiZy7uROdFfs6o2aMfp5YRtn
         kqHyMbq8uD83S4NKrvi9rnzXb9mwcm8/Ozy6UJ9d1JI+Ah+qloQIctV3dSV5PBdOs9Ac
         1/4A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797333246; x=1797938046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1q3HOBCXADHvSlE+rGLwY+JI0OAHP1LadiwKDFWwgfk=;
        b=hVHysB7Fpc51ogyhecfHzQ91yi5ebCMWnMx4k52evMJHcY8iCOagcVv48VerXCyGi2
         7x+y0RkrcZTaRWSuaTI8QAukViaYBHd7TDfA6efjVoiSOWQNy/2lVdXLVsJDo5QpdXqJ
         mw3XQnbOTwJbFOL+NyYEZdw/riHdMZjHAA+MQ9xl+dx5MTUceKm+BZ/h6HWZL2VNKhF2
         eUwEcIeQkWojv8XFNLjeIXtzhpv6eFNugfV+JE6VTmWM1oS48EGEfRUxsDAsI2GXIPfd
         nvEyqTTeC6w7h4lBtNChjqXYjomXXLKDzGWixoWE2xYStsWjiHYsiX8duFthTwQr4vYF
         WX3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333246; x=1797938046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1q3HOBCXADHvSlE+rGLwY+JI0OAHP1LadiwKDFWwgfk=;
        b=jWQxfDPIZp0hNlXBwNXvqF8/Bbd0Oc8lfi1HGvuBVtydf5s6mpcBAp8rzznjz2qiSJ
         R3UUVL0oC3n+nZvXEDrfzPoa6AQwpGXjtSkHStS4Yye4UDhxjFF08DX87giZbJ6DjuBT
         6Fs+uDEVj4Ho4Sr5eOvtowb4tpvOrf1gX0ZowETF7cOlTvFyV5HPIktZc7SAB+MscLMW
         x+Xu+Tk9nJGlno9FLl1131hXprvxqdXsDFw9+kzkg4v/xemvZUp/uCo6R5lkJ5apwD8G
         fTippCPrWBSDtkIceTBwIENhxm9ogRr11AGMQMJKjeiI08JMgLLsF30PoR3sV+kTMIeu
         c3tA==
X-Forwarded-Encrypted: i=1; AL+hErH9HREMEMyX1OtZXV0hg74v2LTNzY7iuIL/VouH4/F2rbmGuzHjL64MXlkEPWk1vY9SkUcP4TA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/grpDWZ8oyofFw44c3Nw7GfyO717bMeooRTmWM/WiiR8aWQoV
	itQaV0HfSCfpMgiETyaXurlU+pXIgKG3BSRsuoqMs4DvZKYCQoHyoYMNBbgxXsFIIIkJxzsvFgk
	UKpIN6DjfzGU8fFGUVzK8rBF3XcJ/HWM=
X-Gm-Gg: AZFdTZcYBOSK5YlQIYdmdpoCylGaX+gc/UJi0h/xDuVcWUwRZLSfTfBjtPrULSiKqQw
	SYoOTmpsHpFKnUQHhqHJ6pOM+FcWkT9Wnc/QXxyBIuyCkDfczEJKJhEGML3D2C6VAhBuIFQMNaf
	a2cQTMKbLCiTBP05bp4Wwk7x+PpY7O56pBsuMzLXJC2+q6pIQUYgMqkTuxmPSnX8+M9PEUNzINs
	7yyz7l14rmybPQHbhzS/X28JIypu2GBliLvuc83O32nLbtq4D0QKdqkbblFnR0kLDhYokx98bpu
	zLbZYgFsc1IRFBw5cSxWb1o9LgRw6BW0rGpV0IqemvDNBdUnXyv9B64pj8monSLEG6FvCqcyUU+
	+NpJfk4d5l6fDvdcUxTjhv2arYBhW5ieMtU87F69INm+RJe0=
X-Received: by 2002:a05:6000:2210:b0:4ce:2986:5442 with SMTP id
 ffacd0b85a97d-4e559c4f5bfmr19009845f8f.16.1797333245894; Tue, 15 Dec 2026
 03:14:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207220307.67956-1-ahacigu.linux@gmail.com> <da56a1c6-0f84-49b9-b2fd-6792a2be3c3a@redhat.com>
In-Reply-To: <da56a1c6-0f84-49b9-b2fd-6792a2be3c3a@redhat.com>
From: Altan Hacigumus <ahacigu.linux@gmail.com>
Date: Tue, 15 Dec 2026 05:13:52 -0600
X-Gm-Features: Aa3M54oJi_V48OQHgks0h1iwEIVQxV3oQE6ka5mjLglL7xWgVnpuP2DVnye0pIQ
Message-ID: <CALjTKD=4WOWhTeb4h56YF8-im01xMsjMxoAJhJrgNtJJyCCo6A@mail.gmail.com>
Subject: Re: [PATCH net] udp: avoid creating duplicate reuseport groups
To: Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, Fred Chen <fred.cc@alibaba-inc.com>, 
	Cambda Zhu <cambda@linux.alibaba.com>, Philo Lu <lulie@linux.alibaba.com>, 
	Yubing Qiu <yubing.qiuyubing@alibaba-inc.com>, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:12=E2=80=AFAM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> On 12/7/26 23:03, Altan Hacigumus wrote:
> > When a UDP socket bound to a specific address connects,
> > udp_lib_hash4() calls reuseport_detach_sock(), removing it from its
> > reuseport group. The socket remains in the port hash chain, though.
> >
> > When another socket binds to the same address and port,
> > udp_reuseport_add_sock() may find the detached socket first and create
> > a new group instead of joining the existing one. Depending on the hash
> > chain order, this can leave the new socket as the only receiver, while
> > the existing group receives no traffic.
> >
> > Prefer a matching socket that already belongs to a reuseport group. If
> > there is none, fall back to the first matching socket, as before. IPv6
> > sockets share this code and are fixed as well.
> >
> > The lookup during bind() may now continue past connected sockets to
> > find an existing group. The receive path is unchanged.
> >
> > Found in a KVM test bed without error injection. After four SO_REUSEPOR=
T
> > sockets joined a group, a fifth socket was bound and connected, then a
> > sixth socket was bound. The sixth one received all 4000 datagrams, whil=
e
> > the original four received none. With the fix, traffic across the
> > original four sockets and the last (sixth) are balanced.
> >
> > Fixes: 78c91ae2c6de ("ipv4/udp: Add 4-tuple hash for connected socket")
> > Signed-off-by: Altan Hacigumus <ahacigu.linux@gmail.com>
> I'm not sure this patch is a good idea. mixing connected and unconnected
> UDP socket in the same reuseport group is inherently racy, and all such
> problems including the one fixed here are addressed with BPF_SK_LOOKUP.
>

The mix is a supported setup though. See acdcecc61285 ("udp: correct
reuseport selection with connected sockets") which says "UDP reuseport
groups can hold a mix unconnected and connected sockets". And the
4-tuple hash was added for servers that connect() a socket per client
next to such a group.

The race in such a mix would be the window between bind() and
connect(), where a datagram can reach the wrong socket. This is not
that. The sockets that lose their traffic never call connect(), and it
stays that way until sockets get closed.

BPF_SK_LOOKUP does not address it. The picked socket still goes through
inet_lookup_reuseport(), so with two groups one gets nothing. Unless
the program sets BPF_SK_LOOKUP_F_NO_REUSEPORT and replaces the group.

> You need to provide some good motivation here.
>
One worker restart, and the other workers get no new clients until
sockets get closed (IPv4, sockets bound to an address). Not sure if
that is what you meant by "motivation".
