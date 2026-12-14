Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797256474;
	b=NWNw0dP4lDwvI9GJuIkzGIPrE6sV1xEsAERb00HVNrAeUFnpxwEaHRwfP9R6vdIfcjAK
	 VLVy4+PxLcQGFlUCOjl0wwzN9fzIDS4CwT5eGzQbVCpUbQSjbZY2PGQ5WrCY18ZyOAaf2
	 syHoyaxAqosn7Nd5uAc4j0/7oGPByf9/wCOO6llhQkuq9LZk4qPVS0vk4zdJQc1A0d30u
	 5uMQG1xAcJKJf0WOeV9qydBRyDF4196iPJSnK3ID9z4BmYedsARe6ZYZS2VEdsfm2gpAx
	 rvesJbfVNyqM6mXh7Mj9Ah7M5xfoFR8C+ilacg2lMwaQvKAEu8k0K3V3LchoO/fqXUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256474;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
	b=damE0TWzD5eNZeRBMRRcM1XcuJw9wzrtQoQ1tdFanrSsxTXFBdpzOG6Ut8jL9WpEBmAl
	 wH64Wawh++Uov1vIdsEW94Z7geq1qpHyVlEkcTzKCmeFNBcz88VXnZDxsRiY0SUD5Sm7q
	 tNfpSmIqIBV8MJuPjUBPD+eLqAko13COlD3ofNsLk9W4VGBIAEbYzjCc3u1U7AO/k4Gwz
	 RKgh5mMhJV7X1Pdaf4VAWo4VHOl4MpIHTAvScqtYR3sDplPMj+vxtNvbS99LvVqEFeaCn
	 I/InGmRwKQh7ugd6O0uAyw98pOLWcPoL34NYi4FMxFsvEkudqrNHZAClPRrB1Amloaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SkNn2azF;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jyy7GWz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7713A606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 13:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7713A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SkNn2azF;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jyy7GWz2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797256472;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
	b=SkNn2azFxswP5albSaZ+hEIfFzB40PsJU+SEFxPSOblz5u8GjmZx8XJNGdqecnKtxf2mU9
	Gv+bENp3W5S6SFusjGol6Sow3NqCY7LV9+Iie6kTXsjPmll3xn1ZpLan6VpWIYnTYqhCWb
	XkNQOz4NSJocR8ecUSJz8vSnyonKweo=
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-605-X8PKudifNaO-kthttTcrSQ-1; Mon, 14 Dec 2026 13:54:30 +0000
X-MC-Unique: X8PKudifNaO-kthttTcrSQ-1
X-Mimecast-MFC-AGG-ID: X8PKudifNaO-kthttTcrSQ_1797256470
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921df409d6cso2085046d6.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 05:54:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797256470; cv=none;
        d=google.com; s=arc-20260327;
        b=JZFw8NH0la3xmfntM43/u/72ETXHb9sOYxZlufqn7+t6ae7uqZ8UaseBSViglxHWgg
         +0q6nH+rlCTsWX1DtLeMFCG5i6crlQ2QWe+L47wNR+PYBAif6AcNTaxCqbCL7bbDGwlD
         IwysKwdGloXqX8qL/AQaZ7TWfzOkg8lBXy0ekvDz4abSyDAyDtizxiwUKUySOeIoJ633
         j6Pv78xDIVb09Nc4EZEvJaYHKbNk2UiGGjSkNS77bRS6zeYeMhUrHOsRO4FcPGFEvyPE
         RpdUZwdvqIYIA+3p6UTOTTs9KMWTCwc6IMvLTwnPZYN+NCs0mipfsGswCqmbD332DMrF
         P15g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        fh=DhgQK5sO+T5s/tNF8jmBBNHy/KENhFv60rYc5OvLL5Q=;
        b=sZp9sEqfRRL08p4YQmAODX1bgJw/XxSc65pNtsKpyn/kSExgNmDbJ+R1mWsTHo61D2
         S4mYTn0dAkgPUu+D7Ej8mLuOTG4SkNANssakMRPvEJCky4JKXDHnyT7t9993gIah6zij
         evZ00p8hdQh1BfVhaMngHJgWRsx44xmOHtQl4Q27XFQPyzyXU7pF3pi+ovBVhLPYCOGG
         kz7q2UfkxuayPIK4C1W9NaWO1dqfFANBkJpzxDNx2tPOgqC7srS9IZ1JWp4z5LMSTTec
         HK0sGiw2/VuVsc4qm20vHvyiDoZ3ticpHa/xnDch8YlYpq5S2ingV9FkcSda/8inhfPO
         ohhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797256470; x=1797861270; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        b=jyy7GWz2KQCFBNU0Bzsatj7UxL1oI2vSd3FIaHKCLK6jQ4PSlVgtthY3uQEpI5lYd2
         LXAZ3074kZlYs1XCD6hqSc4vniSaVyzKGeDJs9hAzbLaj3I9xuwJ0LvUTIYJj0QAd3Du
         HFod/yKNLInmK2GNIbBMr1u8CWfUpVXuShVmc1/kOYFArlN0vXn9PCPixiiUXSneJZ6g
         9DOnCFQtnFwSlNnHGr/+IuR75BooNwlSoz2BhsJeGY6v9oYQvNOGGMyoSC012THUF04C
         oAGt5BT/BDPKFSJrRcBskBr26+LcZbNC+8CreHLYC3ycrSI0UAPid+pUg7EHT8zp/cp3
         Gf4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256470; x=1797861270;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JfFuu+Q4hf/a3bTd4qYuz6KOVRKm7NqTcuDei1DbuFA=;
        b=edGYrQANRxEiNQ6uGAGfutt1s2WEwvDWPp4K78FmYNdg/Vfl057TgDl779pvFQl8f8
         lrUIqwt4ypexQvVZGKvekW7IfYC07vdbkNUD9hJ4GAueAnYGo7smiUhtrlX4qIqV1yDy
         vk9QnIPr4hqXQZ+HYAftMm58Kr9cbC/ABI4VCASlBkLc0jACAtpAwKIqZyTUWBTU+t8V
         /g8voMZiNPR0hK7nTmii1yTZyvqik6MicAM6tJaH8bAFQHjTcCAhN71PtG7wTAgpPEYC
         VoO+CeOPU0JP2Va3hh5QK1c+lnt7zPSlC6wBFr5NAUF9r8ODv6nMpd4gSFiR3aTbNV0I
         2EyQ==
X-Gm-Message-State: AB4q+uEfWVTbd3hni1Bd/yxb/9ACNlQOtBrPJ4ZEfLivhmzoStrmg6QE
	2O88aUhHnmWeY6x8qOY0DDpDY2PwDX/346f/9WNPv+r8oD6elEcsHv1N+5HrElPIB0kbPAf8HuN
	PYca1tr5UZYbe7Ba7KjfE5Iatlg6kGPCbqQkj35yeKszQyGqqY25gqwO1A8MUsYxlFl++iwu7zk
	KaXbT9WqGQLp0hJ3x8/KWN0KASP7KbkXGr
X-Gm-Gg: AZFdTZcNNHZTRdJxmxjYpzFFlo27jmXUg67sUMMASk+k6UMf27YU+hXd6pDnGVr2Szs
	hIe9Jsqg1b0kMyMh+CENei9ZlpHAQkp2mfvWbLjEr7w2/V8sBEcx/67XQuGXB1HwSuN+3gWvNDH
	z9IpS3E8Ym+AGsSsH/qIPwAPiB+thOkMvFj/pbuK7vr8swAsqIyM/2KdbA
X-Received: by 2002:a05:6214:27ea:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923f3b76336mr211462216d6.0.1797256470044;
        Mon, 14 Dec 2026 05:54:30 -0800 (PST)
X-Received: by 2002:a05:6214:27ea:b0:921:223a:fb7c with SMTP id
 6a1803df08f44-923f3b76336mr211461686d6.0.1797256469535; Mon, 14 Dec 2026
 05:54:29 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211170758.91995-1-sstamou@redhat.com> <ax9Q7k5wct7X77wY@fedora>
In-Reply-To: <ax9Q7k5wct7X77wY@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Mon, 14 Dec 2026 14:54:18 +0100
X-Gm-Features: Aa3M54o6R9nWFaXLrBu06rZEq5xQnIVURG5czJzqoASGxPosQbq933oyrI9k1n8
Message-ID: <CANf_8NFWDRGfnOWAKoAyAQGWk0Qnc8xhjCvDAPK--MSP=q0c6g@mail.gmail.com>
Subject: Re: [PATCH net-next] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

Thank you for your review. I will update the patch to clean up the
namespace inside an EXIT trap. This should preserve the test's exit
status.

Best regards,
Stella


On Mon, Dec 14, 2026 at 3:15=E2=80=AFAM Hangbin Liu <hangbin.liu@linux.dev>=
 wrote:
>
> Hi Stella,
> On Fri, Dec 11, 2026 at 06:07:58PM +0100, Stella Stamou wrote:
> > tools/testing/selftests/net/nat6to4.sh does not clean up the
> > created namespace on exit. This was verified by executing:
> >
> > ip netns list
> > ./nat6to4.sh
> > ip netns list
> >
> > Fix this by adding:
> > ip netns delete "${NS}"
> > at the end of the script.
> >
> > Signed-off-by: Stella Stamou <sstamou@redhat.com>
> > ---
> >  tools/testing/selftests/net/nat6to4.sh | 2 ++
> >  1 file changed, 2 insertions(+)
> >
> > diff --git a/tools/testing/selftests/net/nat6to4.sh b/tools/testing/sel=
ftests/net/nat6to4.sh
> > index 0ee859b622a4..e0e10a8a7e42 100755
> > --- a/tools/testing/selftests/net/nat6to4.sh
> > +++ b/tools/testing/selftests/net/nat6to4.sh
> > @@ -13,3 +13,5 @@ tc -n "${NS}" filter add dev lo ingress prio 4 protoc=
ol ip \
> >
> >  ip netns exec "${NS}" \
> >     bash -c 'echo 01234567890123456789012345678901234567890123456789012=
3456789012345678901234567890123456789012345678901234567890123456789abc | so=
cat - UDP4-DATAGRAM:224.1.0.1:6666,ip-multicast-loop=3D1'
> > +
> > +ip netns delete "${NS}"
> > --
> > 2.56.1
> >
>
> With this cleanup, the test return value will be overwritten.
>
> Thanks
> Hangbin
>
