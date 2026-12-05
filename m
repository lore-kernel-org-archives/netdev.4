Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438761;
	b=vYCIfxuEP7I8B2KvI2t4VnBzNEsYkUBtDyUFnwgF1GG/bNn+oJL/axAIx0v7EkmOc4WC
	 LWuwgB5mC/66v/9yKyKXoZ+YJU3lvKTuzCtOO/KgUHoJRufk+TFPHgUoJeLcvU+qEr0aO
	 hS9KKo5WeQXUwPqdJz7pcrnkd7t7UFJc7xKzwrp643uFafLZEY1C2bVqrdBFyzBnvy2p2
	 PKN8K5XcrHeuocXonsH9CEGp/NZDjLJN0ePS2KGcmORQNjtpsVDC4W1yECaBxtw3Ff/yp
	 OVGhlR3GHr151BPJnCDVlfGHPop1mDXeZQkITVyGh3uPmTMeoqstqbMwUQJWY0havnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
	b=Bpzuk8rfI2lBVL06djJr/B37lti4A1ephy0orPZZKK2rFeJvBpjZEzaUj2RExX39h21U
	 TmOYrNHyz9Yc5OSBx9QyUAe0A779zIenFzgiO5NZ78uZGiRXQ2ygYwRs4QvniRHKmhBIH
	 rkN2KCMCp9g3C5qfxXXEqrr3woMfj9ohLDZEKu8ptuDasBPoP7ppFvdqe5hkx+YtvzZpu
	 5GaoYMzG9F8/ycu0IccbLiFMsELEUkhktHwLHhK7kVTfwPlCQuOh6P60HH1lYUv8uqQ4d
	 qp9NAo7DgYEwg+IIyWUUiMFfzZo1vMESDKhRlGQMyObqRi3rd2dDvW8SqzHCYPVC33A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhynVJ7v;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23988606A32D
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 02:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23988606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhynVJ7v
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3282db206d3so1117832eec.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 18:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438760; x=1797043560; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
        b=AhynVJ7vT4oCQg3WRvYnxHuIcHF+kjws0vfOMtrTcVt359erifQeZmPdyGowAAJGfS
         VMvn8Hz2zHfnEoNGHclnpRQzhs5fz8e5yNqRgDyDyYZVnJB59gltmLrAE9tAlv6upk8Y
         kYfdPxvu80anlTXb0DFM2NRAXJP6bnN6u5al+gELjSLz4KpBX9vfcsFT34FsbWvRO8pr
         zB9psTX9YCQ35Qc8Qb9TJt1xTFy/psUykmi1XtiJiGh75NJtI6A3Wk6yl73mj4D4FM/1
         ecX7/i9koeaomk1O7e1Ywg4fRK4b2lWP0rcWF3+I+zKBRTRbIKriDqdpW6mAohtpLxM6
         w9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438760; x=1797043560;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BFri19nyI3akBFQVqA/Gco13e7nS+yLA/Ep5bL1utSU=;
        b=MM6avlVfeP5FrpdAfhElHYndMM1wBDvLnAvMGAaJ1sZGTp/Z4w6LwyrMBC++M+U/eN
         ARENEGddT4q7XNOBPGzdjQFm5eq7a4+vo10d47mYB4urJ6O3ntTql++4zLU7s13hEoDS
         CTxVYSepkevut2bpSqam+pg8zGVpmc+JCUtR6p5mQPL4vHrLEZZF2AEEFT6tMHD+Jcu5
         l0qBFxbKnRckRL/ALTMswQtwXh9dX6GcVoWldPn/3N1X82S7bySOhIrlaQMPuiUmZ0Ce
         bzq4c8Ok4TP/KSekgppR9MjkggWQ/hOtgQafeBBRflAu//Bu/oJkntqoMA4q0zICf9p/
         5sBQ==
X-Forwarded-Encrypted: i=1; AL+hErHUd/kYYnDDupj+ByuWPZ0LHdP+wX2Wc+/RqyIQrx5dAxH1Zx3pxK8fqxSU1w0n9pOWHhRc6eQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zyR+stYFDzCwEX+/LWG3KtxFrYGkMmk3/91Bh+tn/W4+wWCfc
	cD10e2IfRES4uVFqADUUnsWsJVg6qawPO1puw3o14bNQmdCchqOgZoGn
X-Gm-Gg: AZFdTZeNJnBfQ8OXBFvAnxTjGFJK1tRSSlHpRCGVF3J7IP9/I6gAyKh6gtEb487c5IT
	PlnLnwZnsmoo4q5h+SWX4N7bqXDw5SezcrW6NKsxI5HDS6PnW5QhCgfrHAmvdfQAi3JWvi+z/5Q
	ujCwyW68dMzRc3BhkHPgSu0YwuWXOgEaD7Y4j6p5tB251ec9PUIlgEV+RaeZWMlPty/si8kvAdj
	eiHl0/Zc7MQzugYq47kaLbZECN9dKtbI4A8WsDdP5CvetP5tv8itArxoO2o6yg5+Kp0pi+SfCd2
	VmJekYcd7jeu8KR+5F+8PS4ke7X5cI7OuD52MP5nxNpWwiNX1ytQaNUFHpu8THoCoxEhWzJ5iJj
	uyGlgJmsStO7Zr6LzobscNSaP7jkZjXE2d9w5OBJ94G35MGWh3vb9SDFI4U964LeAZWmZ11kZuc
	AfGc4uX8r32J+XMwwb2zDMf8xLkcf+qQdTFBiZqaNmtFSHalFolwdMPnkKg6dqUDsPiDwYex/4Z
	nf/XJedcywgaaDUUvoVY4f+k2RRPi462B760EHUvEHwk4ULmsdcdNNT1kuOjrb0AEEekkcmEyuk
	OJYe7JBEGNF5cjuB4ztITLmshXPbIEtscUe7+vi+uDoGZ/UlesL1P6qjsU1V+O4KWMH963YL4/O
	Gu0vk/4F82+Ak5TE2YTcRocQ=
X-Received: by 2002:a05:693c:8311:b0:36a:1709:458 with SMTP id 5a478bee46e88-387521653b8mr3450417eec.27.1796438760086;
        Fri, 04 Dec 2026 18:46:00 -0800 (PST)
Received: from samniyama.tailbcd61.ts.net ([76.20.4.3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm13758195eec.19.2026.12.04.18.45.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 18:45:59 -0800 (PST)
From: Koral Ilgun <koralilgun@gmail.com>
To: koralilgun@gmail.com
Cc: razor@blackwall.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	vladimir.oltean@nxp.com,
	ioana.ciornei@nxp.com,
	andrew@lunn.ch,
	jiri@resnulli.us,
	daniel.machon@microchip.com,
	bridge@lists.linux.dev,
	netdev@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] net: bridge: switchdev: count an offload only after its hwdom is set
Date: Fri,  4 Dec 2026 18:45:52 -0800
Message-ID: <20261205024552.3649719-1-koralilgun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179634406142.3146.16588048091797797302@kernel.org>
References: <20261203002451.517879-1-koralilgun@gmail.com> <20261203002451.517879-2-koralilgun@gmail.com> <179634406142.3146.16588048091797797302@kernel.org>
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

On Fri, Dec 04, 2026 at 12:27:41AM +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On rocker, this patch adds a WARN that userspace can trigger,
>   and no patch in the series fixes it.

Agreed. The changelog names the case, but the series should not leave a
WARN that userspace can reach. By a read of the source, rocker can
already hit the same WARN on the current tree: when
ofdpa_port_vlan_add() fails in ofdpa_port_bridge_join(), bridge_dev
stays set, the offload never runs, and the leave unoffloads a port with
offload_count 0.

v3 adds a rocker patch before this one. When the offload fails,
rocker undoes its join state and returns the error, so the join fails
as it does on DSA, and the leave has no offload to undo.

Claude Code (Anthropic) drafted this reply under my direction, and I
reviewed it.

pw-bot: cr
