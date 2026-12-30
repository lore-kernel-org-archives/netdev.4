Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798661325;
	b=AqjQeKxFUm1Hecdg9d0fXZiePLR+xw89+lXMkouRbNLQg6/Iv7bs1L7IALYlEwTAQsD0
	 dhwFC8xZNplid5GrcZXWUO+JJZlmI3JjeuR+pPei40S52Ys5UjSHKms7kRE4NKZwMqmDr
	 oedlqRAouS3YtFgWfBmT+EDlQuYbdiXVlU1LSnUMR1ss0IRAAk8vSeWSkDDRyQz3Ym4l5
	 7N+ItEfiDNF+2j4GjXeyMVYDqOOx63+gnwQdCEuHeSgVxJXl0FZsjctkxjo/BpBlFw4bw
	 ROJxBKAJYP/RHsle28Do6JYHwiZVaXnXdHllC4rkkDsSjss25gyS3ja3grxh5Em8b3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798661325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
	b=QaBrXk1I3j9DX5MM1pH194rXRZPL/i2MS+3+9MDZ4Wh/VOMGovJcHAaqjw8iY9jCbelB
	 K1G51BitBGktzt1HMEA24wEsGo/aaOJ3Q9dSk7tDP34xzVTLM8asVpHEbyg8Dj6Vjdxgh
	 gi3AoTZebmqPxjO2DAwTs4n4fVZlAInd6ZULaNP198goqoTqOxYzofYlQmDksu+hqAvVr
	 rqEOnTOaOafljbRsw4pvCEHbhYsbiV9CnlWK2qTq9Kp/GFp3BuWxodk+ESPUKOkkYunAj
	 +QAbutSEjHmlRuYjz5ggd9bGVfZZk4t61CZKh68xEi1465nqmS8iAIuAX4p8Qq3K+Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B048606A683
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B048606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xp89t5tv
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94f7bb4890dso1232459485a.1
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798661324; x=1799266124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=Xp89t5tvosvWZQg2yw1297Ly5rl1d4hbY+d+RJeqRbVvtFq8Me10hCwHvKJw8g7uoE
         IHW8AnssOy8+W3TxtbT+aVpAml1L480lJJi+Q4la8rV5OBJpdbxNV8OR8ZVHEVQvKzIw
         BF2Kx1EwdXONLItItn3m6mvK+Mv3GDMBAMhdCC+SKeV1WieNJPQE7hIJJ5fLUB49jB+f
         j0NEpPO6LCOk30DL4Xu2k3ebQwrzGOp318GhlZVaOjjVOGITVtM3GIciP+GaDRMWcUm6
         20Xk0iZscwz94A9kW15wJ2pPo/8Ce3MKe8hdMzPrgFJNzlWeiLAYfLCFZTmfHt7Su4lk
         rFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798661324; x=1799266124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xEprEQGygZ34FvKvU5pnUp7dV/INygxub71hBTs0JQU=;
        b=ZaXV7HPgpDFiRx+oTAIM3fKkh4MqPSH6pu83Uwv/TmMQ5stTk8whmTNaWUcDwNQuhu
         8rWvGs0QI/VgGts+U7FpolZK7+8IRNiwFFA6ED5IJvlUE24yIWBApqKHOVJ4gFz7pTTT
         eFTypCCGRotnqz6kUZkHNqH0fBj+1uahR0E8M54QsxWq6LW5rhBucZJ5KP/jWfM0tliW
         zrMtvmgFf/cH/wBTc+Ghvmw2J7uU4x0AT/x/hAoajvHhop477zXA0LQXM4JC49Ua+MlQ
         TyY2a4FCkmow1E3IVKhqKTLAILQGt4i5oHKdjz/e/N04/7hQP3qjI7z82NI8BFvMwwuh
         x81A==
X-Forwarded-Encrypted: i=1; AL+hErF+0JMO2Pj+vKG7LrC/udIZy7MOYREZhInS0QCWV9W4jMUdzKXu9QfC89CY4EfZOiNEE9+S9CU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvxoYaSJJ6M/9ns8WPWqUVrRcePp9gFM0F+Xf5RX0FWLOm4s9S
	QB7rDdjLCpYVjEIkhNjemgpOLvIevFcuo8LCIHeI82AEmjp93o3rFfdC
X-Gm-Gg: AZFdTZc7YQxZfkxiusPPhtP1kh+gWfS7IcIFujResCb+xTC2B+DIRY0stv9fuunXXpC
	BMDr5L7qcdBRxoKeXN597izaQfxa1hiemfNF45odZYrqnVTkAFk4LU2dVuo3TU4OUHhSJ9FcEcN
	OSgfPUCHRFilE9VwRmWKhsPCvG7nb5bUUvYCGf/HVDF858Hk1Wmi9I/AQvllPhPVzwQYpkuMIcY
	qBuj8GTkqx5xyR4z0BiVqBRYmXv0HyZ3Re4W8SbTZY8sW9q8cG9wDdLWVp0GYUnvBcBjjVhFjW0
	8vsZg1CRSlNdnxNi8LMPS41q1VPqE+/XupEEQgGCL2NHqlPWrjL4p3hEqHCSl8pKtVYdRgN6QBm
	n6a8BIixg1BoWvoMkI6yTmI9vbSZnRA7qjUkBHJJX+60EoaPjbq0T+Hg3Wr4SU3sxec4hw72CDr
	mBTgxa1CvtqX0ix96H48IUsHjMmS47vxcy3xVQ/D+HCXqB+thQHCIlASeH6veEBl4eqAvTdTC5k
	vah/FWTHYmF4GKcu6HEWcSV2CCjiSGJ5/YMcg1JKrTf9yrfJbxzNqDxrLbtfpPyEVtfL4139hnk
	CVXOIiQdVNzh+jNdQRVMy5J/2O5Y+TUSNWAigA+giibLLQ==
X-Received: by 2002:a05:620a:19a5:b0:949:72c3:def2 with SMTP id af79cd13be357-9562ba34380mr5250839285a.69.1798661324195;
        Wed, 30 Dec 2026 12:08:44 -0800 (PST)
Received: from Turin ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9582b99f58dsm1627154385a.43.2026.12.30.12.08.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:08:43 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
To: Tjerk Kusters <tkusters@aweta.nl>
Cc: Nicholas Dudar <main.kalliope@gmail.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Sven Auhagen <sven.auhagen@voleatech.de>,
	Richard Cochran <richardcochran@gmail.com>,
	Kurt Kanzenbach <kurt@linutronix.de>,
	Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Paul Moses <p@1g4.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH net v7 1/3] igb: do not let XDP frames span more than one Rx buffer
Date: Wed, 30 Dec 2026 15:08:36 -0500
Message-ID: <20261230200836.3699505-1-main.kalliope@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
References: <20261120-igb-rx-ts-fix-v7-0-63b03045978e@aweta.nl> <20261120-igb-rx-ts-fix-v7-1-63b03045978e@aweta.nl>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, 20 Nov 2026 12:10:38 +0100, Tjerk Kusters wrote:
> Such frames span several descriptors. When the program does not return
> XDP_PASS for the first buffer, no skb is built, and igb_clean_rx_irq()
> handles the next buffer of the same frame as the start of a new frame:
> it runs the program on it and may pass it to the stack as a bogus frame
> made from the middle of the original payload.
>
> Limit the receive length to the configured maximum frame size while XDP
> is attached: in RLPML when no VFs are allocated, and in the PF pool's
> VMOLR otherwise, as RLPML then has to stay large for the VFs. Larger
> frames are dropped by the MAC.

I tested this patch on an I210 (8086:1533), as applied in dev-queue
(b4b8b9941870, same patch-id as v7 1/3), against its parent
(96dcdfac88b5), three runs each.

The port was passed to a KVM guest with vfio-pci and cabled to a second
I210 port, which sent the frames. In the guest: MTU 1600, no VFs, 4 KiB
pages, 3072-byte Rx buffers, Rx timestamping not enabled, and a native
XDP program without frags support that returns XDP_DROP for the first
buffer of a 4096-byte frame.

Without the patch, RLPML reads 9728 with XDP attached and the rest of
the frame is delivered as a separate frame, in all three runs. With the
patch, RLPML reads 1626 with XDP attached, the MAC drops the frame and
counts it in rx_long_length_errors, and nothing is delivered, in all
three runs. 1000-byte frames sent before and after the large one are
handled the same on both kernels.

The VMOLR path, rx-all, legacy-rx and the room for the timestamp header
were not exercised, and I did not test patches 2 and 3.

Claude Mythos 5.2 assisted with this test.

Tested-by: Nicholas Dudar <main.kalliope@gmail.com> # I210
