Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973025;
	b=quqYK4/dJnvBeD1lIvh3b69Dc/AIvlsqLV+AUCyxlKtmdTOgejYdfmXxsD1U3Q8F0tR0
	 RnoyKtHN0cS0Nv017eTYoXMFKTUlD8FYIRZ9u+LXpfyi9l5OovS5h3xjkEif3fqTkuwHC
	 Rm7F+qv5Yx9HloEVxL87NksPUiE87VEf4TCUdexjDz7LYnYeyNgH96YgE8QHLerxrrs7h
	 NCKrCEUeF/IviJK9QI/TtpmxrYt5D28N8ZCLug2++a8q4XXHCpQdwhGHZr5S9SdUPOdXB
	 AzyrcMpPZCFcF9mO6rUyghC05s5XACSKPapng8cDBrqRnW1m9FpHdiW06TQ9bJE9CMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:To:Cc:Subject:
	 From:X-Mailer:References:In-Reply-To;
	bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
	b=r9WE3ju0upaU7GvV7hFAiysSbuO8OQsyLCgJt99uTknyw8n4ua2XLz92j0RfTze1n1ia
	 mzWXVZwhVI/+YLmWBZTsqxFQUhPDGIVwGl86PulYl5Vw/1uGdHpKkd3agGKkpxtRsVNkM
	 JKtDbHM1FHSLAuh8E4WIP9IQp12ZtusIwsRjA+HTUYTLrT1JJRHJzP7Gpbk8SKjWDCznN
	 nvX0RRV7Q4rCP5+LOFw/yQ87t672k0Gj0OjabcuXPHiLh719UWNOpeJ+GEb/nRsbZQWnu
	 000+n56utroAarZzsGVNnvcbARe94x1Li5qCPkY3LaZt41N4xy9lMaye3BVU7mFBh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSfuvm6U;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B269606A337
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 20:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B269606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VSfuvm6U
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-952968a0784so113175285a.1
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 12:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797973024; x=1798577824; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
        b=VSfuvm6U/R7AJ2yVfqDQ/DY84a8KgTQc9g7l40SrzNsP3E9roX/mHHvPEHg6/zzBuD
         sm6KQV55EP+6TxZq5Aa8lA2306qnDN2VKArzqis9BnyrBM4t40bo3/GEegGppTShGJzG
         d3dlgWInYRuhLgsbnau+6IYWBvStL3fvRkJ9/s8TfSbj+2W474EFRMtZZIMSQxWIruny
         fm20FsXxil233WMfymyCeWOuN1MNs0c+wRmCp81D2AL4WksqtNTJ6BJ4Eal3CGXYOq6c
         leMkgRHZMIbQWTISxrYVQDZdWdpmj7qdjdvtlHSIRAZLQNsOdN++iG5gaelY8eiD1VKJ
         WUWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797973024; x=1798577824;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hsdc/HDtMlfW4REZaZtaT/Qz6HhCK2wxwIDHFi0VP6Q=;
        b=CCBVjKIIDLe2B86hDd2/P7GOXe5jROkpHbk0GsznouV7abyI4DyQMYr8v2SLxbUWIf
         ob+XgsLv2hUANmTDqjGG8lQ0yOHBh6rIok363Z/YcQNEf7dv2qFgbbyoMLuEKmUm0/kX
         LxmJFq/C5ikLMs9aK6ZNFUIa7kL7asKBtjj1YbopUHEdlq+1GpaIodk/0Mgvjzzvfikt
         zflZjLN78swGIT45YFm5wI0827W3s4yM7SjTSw4Xqb/6Rip13icsVxE+v3mXmRy+Pz6N
         va+s+q+2wlZ5lWO5UO9/YvacZ5geY6IeFtECcHWW2zg2BXoXiEeJEv7oI2xYj/UeCtWl
         GdAw==
X-Gm-Message-State: AB4q+uEa4X/wffMKTsPCX1p1onXTg+yDlG3kDiDB6xk5R6EWEdkWM0tq
	efZRNw/gbx2ZiGdX1316m7s4i7+P1trxNUjZYsPVftkLhkgO18VETQSu
X-Gm-Gg: AZFdTZdz4AQJieKMTnw9GlZiGNGLd7uY2DuD6DQR3p4RFCFaDRv/dpWlwlPVckphWB5
	rkjNJBG2/RsrSrgi+6lomB0j3gi8nGPUilfqxatObcgb6OVww5+7sBzwqHlN4DzVbpsvEI31ge/
	2D4Ja73sywmywvgDcML18vSFgux+srzAoLZEedN+XxaitMnWsFK8bk76FWGtUytdxKR4UhCcssd
	3efKHHaFANJASRTtcn8+ngdamGroERW/vx53YvdWBq4qgYFdU+10Alilnyhe0wcL3gzXrbPx2f+
	2cpjbiw5z+vV3ovzqCT9ApU6dQmZ56StBgbAMNM98hPWS09Ixo5OP2z7ReHqZFfQ3Nt0qrDA83C
	i3qfEib7TUtickPTU1zy1FqNBmQ+1SHKKNlGPaikYoFSS2aMHgBHMjzD1gRSlrxmYrFfIQbyg3d
	6O9PezJ9v9ku+MNxqGpBIdBqfQ17QALde5oNBoRuU+E4GrppELp4L6xXakio7smX95TXuBW4tAf
	8xLh9ZuzJcknba5cvqo3dI/p+VN4fPw25VgHTX09hOMyHtN9EuqWjhn+/uwqpAVlZCezbq4EpnN
	l5rZGoTZjsFHkk8lomSgi+cud1nCJSFK+eh9
X-Received: by 2002:a05:620a:2a0c:b0:94b:fe90:86aa with SMTP id af79cd13be357-9562c2ecd41mr646276185a.14.1797973023374;
        Tue, 22 Dec 2026 12:57:03 -0800 (PST)
Received: from localhost ([2620:10d:c091:500::5:ae6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-95262f128dasm831457185a.31.2026.12.22.12.57.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 12:57:02 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 15:57:01 -0500
Message-Id: <DNRK8RHB8NI5.3VJ0SYQYR1LCD@gmail.com>
To: "Stan Iliev" <stani@google.com>, "Tony Nguyen"
 <anthony.l.nguyen@intel.com>, "Przemek Kitszel"
 <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Andrew Lunn" <andrew+netdev@lunn.ch>,
 <intel-wired-lan@lists.osuosl.org>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "David
 Decotigny" <decot@google.com>, "Madhu Chittim" <madhu.chittim@intel.com>,
 "Emil Tantilov" <emil.s.tantilov@intel.com>, "Sridhar Samudrala"
 <sridhar.samudrala@intel.com>, "Brian Vazquez" <brianvv@google.com>, "Li
 Li" <boolli@google.com>, "Alexander Lobakin"
 <aleksander.lobakin@intel.com>, "Daniel Zahka" <daniel.zahka@gmail.com>,
 "Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, "Kees Cook"
 <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 <linux-hardening@vger.kernel.org>
Subject: Re: [PATCH iwl-next v2 08/14] idpf: psp: add support for psp key
 rotation
From: "Daniel Zahka" <daniel.zahka@gmail.com>
X-Mailer: aerc 0.21.0-threadmapfix
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-9-stani@google.com>
In-Reply-To: <20261216102331.1525250-9-stani@google.com>

On Wed Dec 16, 2026 at 5:23 AM EST, Stan Iliev wrote:
> Add support for PSP master key rotation:
> - Introduce VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST (563),
>   struct virtchnl2_psp_rotate_keygen_request/_response,
>   VIRTCHNL2_EVENT_PSP_ROTATE_KEY (4) and
>   struct virtchnl2_psp_rotation_event/_data.
> - Implement the key_rotate PSP device op with
>   idpf_psp_rotation_request(), which fails with -EOPNOTSUPP if
>   VIRTCHNL2_CAP_PSP_REQUEST_ROTATION was not granted.
> - Make the PSP device generation follow the master key generation of
>   the CP. The CP owns the two master keys and also rotates them on its
>   own: a function may not even be allowed to request a rotation. It
>   reports the generation of the master key with each RX key and in its
>   reply to a rotation request. The PSP device generation advances when
>   that generation does, instead of only when the PSP core rotates, so
>   the generation of an association identifies the master key of its RX
>   key whoever rotated. It advances by one whatever the number of
>   rotations of the CP, as the PSP core only compares generations. The
>   RX path, in a later patch, reports for each packet the generation of
>   the master key that the key phase bit of its SPI selects: the
>   associations of a master key that the CP discarded stop matching.
> - The PSP core gives the generation to an association before the RX key
>   is allocated. If the CP rotated on its own since the last RX key, that
>   generation isn't the one of the new RX key: the allocation fails with
>   -EAGAIN, once, as the generation is updated for the next one. An RX
>   key of an older master key than the one already known is refused.
> - A rotation request that failed or timed out doesn't change the
>   generation, nor does one for which the CP doesn't report a newer
>   master key generation, which fails with -EIO. If the CP still rotated
>   after a timeout, the late reply is logged, and the rotation is handled
>   as one that the CP did on its own.
> - Handle VIRTCHNL2_EVENT_PSP_ROTATE_KEY in idpf_recv_event_msg() with
>   idpf_psp_rotation_event(), which logs the new master key generation.
>   The PSP core isn't told about the rotations it didn't request, like
>   in mlx5: the associations aren't marked stale and no notification is
>   sent. Document the limitation.
>

The lack of true support for external rotations in PSP core is a bit of
a gap here. The gen sync machinery should harden against the most
obvious exploits of getting bad data past the policy checks at the
sockets layer, but things like notifications for key rotations are still
needed for rekeying. Do you have any work planned to make this more
supported?

> Signed-off-by: Stan Iliev <stani@google.com>
> ---
