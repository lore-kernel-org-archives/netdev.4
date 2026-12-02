Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226640;
	b=iO2MSNUExp27ETtku4verHjumzgb7HbyW+h1jZowfNGcabsJYhKk5LkM6w2SShe2kJxI
	 PVyawEwyF5b8DbFfrgm2DHoiZv1J9wb4AjWhFUML0uFwNZ2m++BBrM8Av2kd6WcnBlsuA
	 gL+znqpVo/aYQZTwRwSsRpvwj0uSw2/xBfMHHnql1DXEhoC81JeGYIEVkmf+6C/WNiUte
	 ZkPeRGK0Ao2eXcQmfHANjDGYSdApn3gWrrQtxt88Ic1jyODBrG5HNn22mrX3nKjk3xyNb
	 QkStXQ1slpo+6S7iLBrCBZ9lpQU8RQcRiYFg4gE3peybACdsunc9VeYrwY4fmqPPFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226640;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
	b=yHvYHX4VExN9hYSJrvsHPhsEsXl57hhwD2xnc1PGZxhDSRz3Z+7vXrK/z1cr4GLu/+Ml
	 776o35Tt5eWgNSaWCOEq/NxDCUx7uWDbKXlw+gu0Lde2pvmKfwdPdiQz5saGEyEvRbHBz
	 9FR4vKObmMdOJgyrtzQFZoE7AKJLuR/qT4BQ/XiINUBoB3eEMDvX9bfdtxEWpXeZ6eSup
	 wtYSxZKas8efx5Iu/BuxthO6r9dn0ogXuAPb+TnfccNMFv2qfTMZDzAmMhu9rdjupFXN4
	 eAoMiqZOSm/sw30i6AXtCWxqmA2Bg3piFEvCqIWJ82AM8Q4FHYR3h2zC28qLYwhjxzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TPsmUlZK;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qckFrMUA;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A768606A327
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 15:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A768606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TPsmUlZK;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qckFrMUA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796226639;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
	b=TPsmUlZKrJjoZxLAlX6UbPlqabdldwticwgRlWY4KnHBBsi4R6WsReR7zDIxjYt3LgeLJh
	bkZka4bA1xZRrtNm9kA593i1cqhrFqR3abajfITVcJXac70oDsVGzSFFhYzcpcGA914ees
	JOXcHt1qDsCW0fYKsYbvX1eZqJl5/gA=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-190-B9Mh3j9VNZOAUbThK5dmzA-1; Wed, 2 Dec 2026 15:50:37 +0000
X-MC-Unique: B9Mh3j9VNZOAUbThK5dmzA-1
X-Mimecast-MFC-AGG-ID: B9Mh3j9VNZOAUbThK5dmzA_1796226636
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4a68703d177so6578542f8f.2
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 07:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796226636; x=1796831436; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
        b=qckFrMUAKjx9MKi11BUKheOEcVk/NHESPx6bGorupRsgqFzfMV7/Yu5X4dDEit8lN/
         moJ9KEwIunnNxoCY9PJdxDdTI7CGM10+5641Mwyjhf8erUKdDS6kD0Wx/93BKGPD4uys
         519xJnTXz6wGURzCrji1CGUS2WqiQVzqM/aLcGJc5+zowkPZqZG3cKd7ifP62VhX2JUB
         rsd8mRhy9uVxBRO3aJVRssMmpWO8K8kQJS5u3PfCMWRSHwO8tiSyAzm0hoWWME3eW58F
         0jY7COnhfH0ECYIQm3EXmnJ7KFjx6z+glroZA/I9QdzzwXSOjyt9PKP7TMqPAKjzrgMj
         /86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226636; x=1796831436;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1XZI8O6VVnhBjDzA1OXE8m5cSfsGm1Z/3Cj9JtMSuzc=;
        b=TkvTgAjTPtgzA0joynsTzc394lgPD5Bvb1hB0GMkSdFXp2i7Qq6O5+4grzeanyneXr
         uuDB/YV64mcO+NOkixooux7x9l/y5UiW5bUlJ3Cnrwxh64e95uU4K45ZGFQZOM4Jk0/t
         UkjOgUX5oBcw1AoyIyQ7OjsSLvfmPUL+Sifr7SY/HqzZWiat73EymBC4JtjfDU/UonRF
         Z7gGfgcaJQHlKUF8A3wRgsAETZQJ86orM1atwG1S12cx8XihOelL8ZIEloi0FVzUKrWE
         czKzwAWX8Jto1AHcVJzq5totKp/aV7xqVhrVbLqfcnRW764OnfLWwnFOPSYT9wBJrr4Q
         82pA==
X-Forwarded-Encrypted: i=1; AL+hErHjWoQPFqeIH3FW4j+57L8JpkpAfl7VS0tok7d/u0LBdfh2Rj+I1dL3zTjDM7wXHB/gRftd3z0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+94+O+HndnbXGZBHGLKhWJJM+3gwROvzDkZsoJznPl1v+p1skw
	xzYJybvNNdRi/0Y2dbFp5WgmYE6IcHKOFSYRXgIgBrh+xrhSpjd+OQge4WO7gh6JwE7kUThJhQp
	4KCFxHoLgE1tB1H/BboZcJ36FDXD7TjsCvsU+tNPiq0E/l/2UY6EnMWvlCinxQX0MhQ==
X-Gm-Gg: AZFdTZfCTAy9xDwkaIMdrijpku+35foLazsxB8XWSApSmfitOtE2CfoLRnPC0XbMwS2
	NcUgS6ISwTXWTfg1QdQNDDeeezjwczlHvUXCwbdjr5qzvtIy0oIpGsyvOHD3I0drYgwOD6/ECaL
	1eK+P+Qs4HNfLV8qKKgxzWrUsxS3scPNv1Ee+xtTF1OSX/AhjHOE53KQLj/a4XMjGzwm3agdavE
	ydJYjZ9c1ndRIwKz+sDkbY/6XPT+DmppOTcl0NlA9P39wLE6QXDwE4Zqlm8PRNxRu+jDgf4MwZb
	YFwgIYhP2YUdSbdVRUq+/FjeW3ZQ2i/xmsEdKLLVDUt+q6dS76XPSFZf42MBZ3zjoWzYVb0JKXK
	UuVsoATCuqOq2yZyhZHemnlSoJiTArODkONy9wn+RebxCUqiKncMtyZfxPHvtf3/BPGXQOh7Fty
	/y9zxq5V8Xus0P6QmEhkOS5xrHMVkHtHPiIEe23cgTFBo=
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4abb19c16f4mr67733224f8f.23.1796226635671;
        Wed, 02 Dec 2026 07:50:35 -0800 (PST)
X-Received: by 2002:a05:6000:4807:b0:490:39ba:4359 with SMTP id ffacd0b85a97d-4abb19c16f4mr67733194f8f.23.1796226635183;
        Wed, 02 Dec 2026 07:50:35 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110ba3sm65011049f8f.35.2026.12.02.07.50.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:50:34 -0800 (PST)
Message-ID: <049b4904-e631-42e4-9860-0d3ef88a4a77@redhat.com>
Date: Wed, 2 Dec 2026 16:50:33 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] l2tp: panic in l2tp_tunnel_get_session via
 xfrm_trans_reinject (Ubuntu 6.8.0-149)
To: "Kimon (Kimon Zagkouris)" <kimon.zagkouris@e-technostar.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: "jchapman@katalix.com" <jchapman@katalix.com>,
 "tparkin@katalix.com" <tparkin@katalix.com>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
References: <TYUPR04MB6962273762EAD6DC85742F6AD74C2@TYUPR04MB6962.apcprd04.prod.outlook.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <TYUPR04MB6962273762EAD6DC85742F6AD74C2@TYUPR04MB6962.apcprd04.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/2/26 13:21, Kimon (Kimon Zagkouris) wrote:
> I hit a kernel panic in the L2TP receive path on an Ubuntu 22.04 HWE
> kernel (6.8.0-149-generic, package 6.8.0-149.149~22.04.1). This is a
> distribution kernel, not mainline. I have not tested a mainline kernel.

You should either reproduce the issue on a vanilla kernel, or report it
to ubuntu/canonical.

In either case you should decode the backtrace - see
scripts/decode_stacktrace.sh

/P
