Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958021;
	b=Jd/F4o4KQwsSAIvgBrLAAqVKP5iKQP4y8Pr7M+tlSIX5nt5Nk1H1tB2e7gtLQJDuqVzb
	 fx2cdkAogh48njQ8WrzN2FzEoSAevg2k/bVvXEfrNX0nkoSfwGk5qILu8xdM/nu2BBqzq
	 tt8Q2EqE+GZtGYdcxwesDQCT0s2kXAcqIaqOfIu3aZJwRFXKgsHRdTU1KlTbjfZhdpEiK
	 RqHGk6Mf7Z7KrWL8lK4dPT4vugJG3eZ2QGavVt1GTpu5XCZOC88DMazTKdT9GCB9G9dRc
	 IdLjGw0pnV4NzewFLBqeWTj/t39MYh7axgO7kHAPBVG//jBMywwxAk53NvU6k+rHZ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
	b=yUAIF4MF3XmQaTOCSitENmaHogr2smNHUNpFpDeObVpNUBcZOkS4eSkn3gBWbAkd5yZ4
	 +KiOoi8eburPQQ7JNTklAIoOCIBz90Lr/4496Wj1d0g7zhIJe6Ax5YZlyvKv9kjndfnHk
	 CLUS0SIZaS4o874jJT0Iow986x4PgjDGuIPQKQq5z2CxBP0BWoD40rM2pBx5JDTuKzIdP
	 o+mF2iXRHVPreKTO9jFQSLix2AgFKpx0Y7XY/U0tP7RMAHomxInJeRKEleQHFSkdVoD2Z
	 U6cgceX7UXF2W2MwMyl5LBOIVnbrt04vdzr8kQgw6s5le+d164/WJTBHvTgP+t4dGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbJ1Kdl0;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04CDB606C2AE
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 03:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04CDB606C2AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hbJ1Kdl0
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7db39aa0479so116458137.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 19:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958020; x=1797562820; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
        b=hbJ1Kdl0qTLEpNSbMb/DgIuvqxnB2CD9SzBup6ThsqBNeDBKYZ6RGK6P0sqmGPBV4J
         Bu756KVqO/iQuZZgvGE0zhiG3NVSDB49IV48LB3JxvrT2jfXVx8F4OGuzBSAmubJhc3C
         dcR/h/tEVoQ2IXX2B6bdl/V/VOSG21AX5I5n5fvOgNLTAGaA1u62yW6qpAY9gOIp91Dq
         B129FZ09d+SzEEnBpGwU1EVtMNMbjsh2JbE7aXRD0DsiRGoBbmAuK6RUR6QW1G7RfIe/
         qDzhov/5HPr49+k1EJ7I371M+RxAV2nOt93UDqvqQrJ016DhnA1E0vebsXGvAoKFGKaG
         D7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958020; x=1797562820;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4qH6F56fiJuCXLTU+b/qeM9q7VtVf4CLLy9RlnDfZE=;
        b=ABfZXM+IOuz3L4hzxoEQsV2Hu6P5eAtwqy3Chee7bF4VjmxsLN2cAsLKojOFVsuoF7
         12HHQdPjdMiCvBZbBDAnWjGpEFhzHpEjkSjzgVIdhQw+/xgt2W/7br2JvebMgzasM6L3
         mXuXMNGfO+Mw94fF+hfItKNCCMny2n+AyeXov4DJHc3vyikF6cZpfvuNyqdoIkNzNfVt
         PFZ8AfIsgUHQXWqJiW12nN2TgePW5jOmn13IBlE3d/YcuZu2ujdV2uJIbVeTsy7O31nZ
         2sPU65GwzpPe6p4kZwWAn7KjHiTjsb7jL2CNCKn+BQwsXcGKIsGcF21rGjbPezA7ZJGF
         Mf/A==
X-Gm-Message-State: AB4q+uFuc7ptvAOgq60/GvIJKrAvtQIqiBoBRvsyPbHYSb8HQ2EdC5R7
	5Gp5oEQfMqhUHoWuMyRnPJ4YGNP1U4gS+M1wYlKk06ZPLvEmJWlA4/H3AcSNig==
X-Gm-Gg: AZFdTZdxftyY98r+Sc+hXFsu20RiJCVyYRLpyWeEi40sXhyx874JhZuirVd5g7nOtwb
	QFKiGgjWQqGOcX7rLGFMpTiC26EHLnxkIf8NWGu46H4ogD8d/H47Vtc3/8sROQPXpR6rodPiRXZ
	9dIwXpRXIWtwUANrCQtKPYv601xzz1ixtpvVBREnnGfVyNKskjjF57k8E+V/xTy0ypFDx2BxCb9
	VuTQrgXC/gG+/rSarToI0URt5yaynlaStyQXTcqcBOjw6rD5WtffTvdVnhHzZMHy3nL0K0RODC5
	1kYVSrQDwREMKh7OvLEaiUytgYd7IOwWkOQl315Apf97xk6YmmiiiCw25DD9bQv5TQVmDFz9Md3
	atqtH6MsQ3PnrqZ9k8g4LNfn71QAwJtynEKIZDkLW7mi76JMxk7ieBN6oF+DuUCgmTfqNvLXYrF
	1tv35Mjr4no7sbeiCjKyuK7FyiLAdd7ylOctHnOoC4r2fJ4LkQlntUeGqscVw/HZmhL2vA70TPr
	kvmJFr+7VdDf7AHuWsXwEVjHi0jb+fAfdgNQa4WglSjZZiZrWgRzvXYezw6StnVg+AhoEy93T3F
	A2cUbrgGZWvMW9Z3W+V66LyyrxPD1Z9NZO2oN1WVXv7muhr4+YZXbOKGw2jg0e8Oi31Cgchzh9k
	AZan8S7JCh/ob4l3HEnsS8fhf760Z7QXREw==
X-Received: by 2002:a05:6102:3911:b0:7db:383a:a9ae with SMTP id ada2fe7eead31-7db77caf211mr228415137.15.1796958019853;
        Thu, 10 Dec 2026 19:00:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2a5ea3sm514643241.4.2026.12.10.19.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:00:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 19:00:06 -0800
Message-Id: <DNHKG7Q32UAV.2AVQY7VF8PENC@gmail.com>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>
Subject: Re: [PATCH v2 2/3] bpf, sockmap: Fix recvmsg() stall on an empty
 UDP datagram
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Feng Yang" <yangfeng59949@163.com>, <john.fastabend@gmail.com>,
 <jakub@cloudflare.com>, <jiayuan.chen@linux.dev>, <davem@davemloft.net>,
 <edumazet@kernel.org>, <kuba@kernel.org>, <pabeni@redhat.com>,
 <willemb@google.com>, <horms@kernel.org>, <cong.wang@bytedance.com>
In-Reply-To: <20261210080717.714793-3-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com> <20261210080717.714793-3-yangfeng59949@163.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 04:07 PM Feng Yang <yangfeng59949@163.com> wrote:
> Consume the empty message in udp_bpf_recvmsg() and report it as a zero
> length read, the way udp_recvmsg() does. MSG_PEEK leaves it queued.

No. This covers UDP only.
recv() on AF_UNIX and TCP sockets still stalls on an empty sk_msg.

sockmap is unfixable. I asked for a patch to disable it:
https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/

For UDP the verdict prog can avoid both stalls today:

  if (!skb->len)
          return SK_DROP;

pw-bot: cr
