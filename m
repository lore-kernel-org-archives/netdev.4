Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296805;
	b=sTQv6KflTrSPv7Xq5vzslBsA3C3R7VjMFGvXdtneEERIXJ0/mYFDwD3yqq0IdfD9MEb1
	 OZ3FabswIL/wDqiZPWqfZIcTPjAa9GJdD0Y2eT7s63s6HBkJekkJtRNb8fjI285YRmOTb
	 jdNF5/WNreILNqCtGR2AoVAQmiF78y9E7FNYiKObtXqTaBrmFP/ex7O6bTxYI4IR+wvsN
	 mdIrdQWyvIjYymPk6393Ban+KjT/ebPPtzis8amGqhGMg+UZb1CVnS6QF3FHIOHy++a2M
	 4EKj51GsHcbsTz+dEZVq3IwU6ucR9GyH0IrhN/UWL3K2+8xcDo9dw36LN3gS5U+nJQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296805;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=51jteQKkggwwjsQgQrcx1PW2/rs5afO4XX00jGo9WN0=;
	b=LZG61m9WWzQpbzObq62IThJekEubqRmNLd8ed64rxJV/jhRh0uyHlwuEqRNoSSDVLW0V
	 +/BJZfMezYn5oQTiu3OWnbUZRC4QdmMf5PqHpmrXbwSf+EIesLPe/kcXGMJYBcCuxAWIZ
	 62E4njfwmCtihdSJapf/IUOQICCqY7P3W5EwVRh6uVDRll80JYh6A/lSXUQRfYXZOY1Ha
	 Jj0I0jWBI1xBk8Fpi4fCboccHUEOD853U5xkaJtQml/MPPamSQfdONH3v4H30uq8S5w9r
	 XhzUxFgNPqfsLrtddUeGtaagl/x3D1NxKGrLMeZU4jOelLpwuvpv1xfrlXWQVV3tt/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CvlbTSST;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H+1Ee7iB;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB00D606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 11:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB00D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CvlbTSST;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=H+1Ee7iB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796296801;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=51jteQKkggwwjsQgQrcx1PW2/rs5afO4XX00jGo9WN0=;
	b=CvlbTSSTB0DhqFquHSc983I1B0B4/66tS0NnxbrSmXaMgA32Ov0JT51iLfr6e2w9L7qafw
	tIkL4zkMRwX7/ULXUjehrkYUt+/OvmhzaVZISpy78oNpTRPC8AcdMxN2WzEnWBKBGeeLDL
	qiC6DwdLyFTCiIxJXXLqwjeglDndqj0=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-A99j3zqIMwCYLjjtJAizsA-1; Thu, 3 Dec 2026 11:19:55 +0000
X-MC-Unique: A99j3zqIMwCYLjjtJAizsA-1
X-Mimecast-MFC-AGG-ID: A99j3zqIMwCYLjjtJAizsA_1796296791
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4a80bd45e1cso78750485e9.3
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 03:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796296791; x=1796901591; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51jteQKkggwwjsQgQrcx1PW2/rs5afO4XX00jGo9WN0=;
        b=H+1Ee7iBzKIRXpgEV7UhtmV7dQ/VXMwwpa8WCPzgDWTYu0nHUMWN2RFCT1Fq/RBlng
         rONcQ3O+lr2nvZ+sENH38CZ9NWxLGay/gmsMAYB0GmR/9gL2TWn2/Wuz1kt/vxCYGxqf
         L4BfzhfZUfG9ffXDkg6/gwmQIw5V44V3yHyCe6cjILAYGFGM8jYRV3AFQ4tkiucmfYQN
         3OAPHc0KNZ1iBH5UR96XnbaOROqYFwZCieaAxThIpeeKunOWua2mKb8wqap/jN32xOWG
         2uBKnMpoRA0ohTSmSe/80ARwnye18ZAk6HO3A1fhVMjE9kb+77QZ3BejqgvCIia/tKxy
         vJ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296791; x=1796901591;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=51jteQKkggwwjsQgQrcx1PW2/rs5afO4XX00jGo9WN0=;
        b=lajrvpeqj23dMLGJ5c/edDC+4o8Ru4Z/TEAe9xE5+GsMvgXaCMhjXwTV2pY0GeTbrK
         nMARPJfyeakfjNERKo6w3fi2YIIyACk6EBsfTAKo9850jcUup4JIg9eHVsmaohIRKbV2
         gEnW2boj190xOctXwQp5KTTk55PfFblej5+ZXlzpkd/gc0cXSLWxfEfbrXzKlb3HmsrK
         j8+fO6aCXu2STIxVQh0Ui1BTwEtj9IVqXX24bcNpEEniF0Cn/0NWvBEyKbyRSU/JhN8H
         I+qv7MrSHpNJ26dDplQbqPFbLgc68i2vMzMAx4l1ebhhJALalocYLYCaYcHJPRY96mXS
         A6ow==
X-Forwarded-Encrypted: i=1; AL+hErFApCE19N3vD2BDHysnKCoQgRy+ms+Z+oN+ibg1PqJ6M2HsWCrQNQfCqIFqqDxmIUHsO+XtLCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+DrMAfzhE08hi0ZfOgckynZRQe64ODql/WNEDPAYVL2aOEFYVU
	sTrutXjktYhJ9a7IRvXRayzdFX0dKFI08DJrr2qS/fHBL6jeStXkW9ZXoZkQNn8Hcgyi1vtWv8D
	1zw3bdmq+V/vBnL/OcPMnZ86bVfFVweGzOXvHpzTzr67fIXtN/U4/ZhPOyO+7sv91UA==
X-Gm-Gg: AZFdTZdhnI/Z4ZEi/gvh+O3S9xOwz4Mj5NGTDzOsYg+WEU1qYOIn85XamCwEO7wgCD6
	xGCn37F97c/9qvZYuo3LempvHf/JCFI9GvrkhNSdomg6uWxUeUjAsTfiXcdX08ukYCNCmYXHl/G
	1LCJuETO9QvIKafAXrl++rbG7vKTFXWbEeAH83JaUe3ZV+IfIlkqBiifz2rC/L47UQTbj9b19YW
	YdUktLLyOwV+Ti6wUwUE9iXJxcGQZtry++BxnWuICM0BTk8IKW0ELD8H0tsYxqiUOPZavNQhTKg
	ljGePRQglex3K1CBDveOYzPp2EV3wnPZd+qT5vKkozrkHnWTFZpsonm2OfbdwAgEzPRGT/Yg3v+
	A4L9nbw0R1Oxh5TLQDi8TG5V+8+PaIKeU7exzxiW9YpgO5bXQg8ml5dy5Aj4XLggUfKdcdtp6Cw
	qKVPajjugdMomFY9lgXz5g4DAwO6keggqpHeCAzZ7CDBA=
X-Received: by 2002:a05:600c:a309:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bbdd65a68cmr48425215e9.4.1796296791249;
        Thu, 03 Dec 2026 03:19:51 -0800 (PST)
X-Received: by 2002:a05:600c:a309:b0:4bb:d8f0:2088 with SMTP id 5b1f17b1804b1-4bbdd65a68cmr48424575e9.4.1796296790699;
        Thu, 03 Dec 2026 03:19:50 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm71667115e9.15.2026.12.03.03.19.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 03:19:50 -0800 (PST)
Message-ID: <187600f7-06dc-41b8-94e2-62b06ce2c528@redhat.com>
Date: Thu, 3 Dec 2026 12:19:49 +0100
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
Subject: Re: [PATCH net 0/7] pull request: fixes for ovpn 2026-11-24
To: Antonio Quartulli <antonio@openvpn.net>, netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>, Ralf Lici <ralf@mandelbit.com>,
 Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>
References: <20261125002239.1191542-1-antonio@openvpn.net>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <20261125002239.1191542-1-antonio@openvpn.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/25/26 01:22, Antonio Quartulli wrote:
> Hi all!
> 
> v2 of the ovpn fixes PR, addressing the review on v1.
> 
> All patches fix code released since v6.16 and carry Cc: stable. Let me
> know if these should rather go via net-next.
> 
> Patches 1-6 fix issues reported by Sashiko and confirmed by code
> inspection; they are not triggered by OpenVPN userspace. Patch 7 fixes
> a selftest crash we hit on musl.
> 
> Two of them fix crashes reachable by a CAP_NET_ADMIN user via netlink:
> 
> * NULL deref on TX: an IPv6 remote was accepted on an AF_INET UDP
>    socket, and ip6_dst_lookup_flow() then dereferences inet6_sk(sk),
>    which is NULL. Such remotes are now rejected and the socket family is
>    rechecked on TX (patches 3-4).
> 
> * Out-of-bounds access: a raw socket with IPPROTO_UDP could be attached
>    and used as a struct udp_sock. Only real UDP/TCP sockets are now
>    accepted (patch 2).

Patch 1, 5, 6 and 7 are not net-next material at this point of the cycle
(likely regardless of the specific RC number): low impact 'broken since
day-1' changes are targeting net-next (with no CC stable).

Even patch 3 is borderline at this point due to it's size. Any change of
a smaller fix for net only to be reworked later in net-next?

Thanks,

Paolo

