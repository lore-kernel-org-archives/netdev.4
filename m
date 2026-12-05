Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501735;
	b=PoCBm+1fFCtI/oiha/ME4HM7pMxt4AoZ6BG8OOneSrixFKtAW8Y0ufTSw5eU5uMCiDGJ
	 tXv2doRPGyt19VB9TBR40oHaYJI/P+k8bEmC7wHt9iLtEVH6WpMQ9D0/y4wzINeut7yF0
	 b2dbSy8jzmL3MzH9xzu6WlwvWcLjcIZXJLeX19lXgYAZFOHzX9KaJBaHRlsBLENC8olpg
	 GzSGxBxmCZb9IYofdDMeE/8XdCHe81ExhPczyclhpio4BQjozdIetY85CULqZBAjaKBlN
	 lHc30aIKe03oXHewgq8ZjKzkYbkQUOO7RsyRfdbZl5efFaudm/sCXGZPV0kn8pdtpog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xEyc7jj9l3Vv5grnE14p0jhxvWD476Xq1reG/+klFfc=;
	b=ObA79UUSoWihva1ESmB7w2YmYK/iF2UJBh3lxXum+2FtbESBixzwmfqp16IMWd5gqezw
	 cVV1QSyO5g0iSn9kH5yZd9ejWvO4ZwT4RdloVvIDHtNt8Nkc+SdEbqatzeloR02Mm0aI7
	 7NdiV+yYjSBZnTwBNusvsuM6NA8lheW1RfGEdbf6qYgW8wNtW4G+12Kza3N80tCmIoUDk
	 78OECwEoRS1KMIavKlM+evEiGLYUvJmWok+dTIa36BDAc+vYZBpXjjJXeDoBVoabVUbCm
	 RdKSa3Q2TjTGhXuLlDQbl2fvNeGO7Lr4QJYicrO0JKkb0qP0ApD6JXkPtqm9Zd8ASmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xpHjC2/v";
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC94E606A31F
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 20:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC94E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xpHjC2/v
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b51871c5c4so23522047b3.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 12:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796501734; x=1797106534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xEyc7jj9l3Vv5grnE14p0jhxvWD476Xq1reG/+klFfc=;
        b=xpHjC2/vd4Ew7oqTYJeYaCITbOBkd+igK53pLMITOzvFu2/yZp66+U8EunatvaN1FA
         mG4IuvKbrndkqPwkTUJSw2AHQBsQXsOdmtT2em0+YHe0Lrtykb4xS4zQ5utAyEiXpd4X
         Z2CxqqWi4oevIkabOqIFg7j1ZhWJYRgdRSCSpaKw2+9ENBgZ21SinwWjvF1gF9jMjqhx
         jCQ2COKkQ+oOCzGM4sEmWts20NVOlbf1S8/CHDyU266BZJ1rH4HoQYZ6BtqaWz7rOtlK
         medk0rWqfiXQdH059XpIlS4cwpVVdFE585SgZi2Qs7t4XN1oTxwwxgB9O2KwXkKHlegI
         e5Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796501734; x=1797106534;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xEyc7jj9l3Vv5grnE14p0jhxvWD476Xq1reG/+klFfc=;
        b=F2S41uyoMlVQIJQJXzdb0z26J/sHsI0e4btBDoM1oXMvJU86kYTw8V5qiJ6RkimA0M
         IlEA5Z/SktxHlCC25e8weQP1wGq+vVXQWeEBhcOaj5BS1GXRZmh/or8yOQokkKJLtvLu
         edqvu3cuIRWI3UJS9pb4zCfcnecQ+pZewkgf4mNQwvc018izvlz8Gwe10SMcUiXwVoYn
         /NyOYB0xAZx9FnCy7BCmnetleCw6dykasI93J9XPurytjxskzXYn6zhV2fOWNCX4Xf0m
         I0nQuIsGa2jNM9Jwn8jYvRNBJxQlqbwxnM3qTz3sdFzdaQDtbmekuBY1TIOJWVe85y4I
         o56w==
X-Forwarded-Encrypted: i=1; AL+hErFMTtWcGYs58AcSiCX8ZIPcenlILHwQd6CqAUIKfej9FG5jjeujgkiWXkBeydBH2TpZnd5oBb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtrrEN+mT9/Z8ek+jYquYtHmZuZvIePX6I7FwzpjyLbn7TG9Ds
	EgBSN0Q+RZRx5fkPJ7d7Ba305cZGFSPplM/uQAvObXTOLFII9T8cMSY/
X-Gm-Gg: AZFdTZdIQompRaqDBzzvYMG2UUSwuTUvFnCEmCDkN5ePrXohrH3iY/3KZ6dy+I0pYek
	d7nY2KxgM+pOz5aq2zS0IrjpOoOLxn9h7ScOD8c09BSpYOpjzVeon4DjIsSvSoWmLRFEZoxtUNp
	dX/64qU4nnJZm756g9ShvO+8el5XDmaVuIA2O0h7W9baPyRHd08e9IO6ZzHoEBji+Idu0GuYWiL
	Gpk3ACblYMQFTh0jdJbUIMwFYO6Omi2hOeyNe7VCJIkCdDIJML1aVoJdgflzY58ZviYsXtrFd5o
	oT5+v2AecDNGcKkPX7yDcvuGF8MJjMm0HM/2stg0e8RZbGNmltCiMgepG5agJr+XUHiPNlpSX2w
	36OoHHVa0OZ8oZkwh4RYQG9AsWO+HvmCVmRRmvNHSQb9IAMqWSpkcoNQDkPfuiwWQh6G98UbiYv
	I1YaOy8KGkZ4qlzr3jBjyNHjxTKdCtsUXiQg1X1uvT+ujq222xlFh0cjPtTKYUxRodCnMYpuFnY
	YBE8YkuKaOF0XtDph5Alw5VUk460tC+t9uPMlKiQe8klD87yss9MMePXFmqeUWCVes2tDl63eUj
	UD9O50+3kJENAUHk5gWPpeZyxG7HlpbLPs97ca3++wS5xU2QyxBd+ilGHrUrRbNRTKkvR/8Klwb
	ilaeMUSNCis+UrlKACCZKjH7gmc4zYRjNMbOIzdLWtygzA2Zxls4=
X-Received: by 2002:a05:690c:f84:b0:8b2:26d5:7878 with SMTP id 00721157ae682-8b660d9209fmr26447657b3.25.1796501733851;
        Sat, 05 Dec 2026 12:15:33 -0800 (PST)
Received: from [192.168.4.55] (76-224-22-216.lightspeed.sntcca.sbcglobal.net. [76.224.22.216])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d93133sm25442017b3.28.2026.12.05.12.15.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 12:15:33 -0800 (PST)
Message-ID: <d3bcacdb-8331-4eff-9316-5d638473c6e2@gmail.com>
Date: Sat, 5 Dec 2026 12:15:30 -0800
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
Subject: Re: [PATCH net 0/4] eth: fbnic: queue stop fixes
To: "David S. Miller" <davem@davemloft.net>
Cc: Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski
 <kuba@kernel.org>, kernel-team@meta.com, Andrew Lunn
 <andrew+netdev@lunn.ch>, Eric Dumazet <edumazet@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?=
 <bjorn@kernel.org>, Bobby Eshleman <bobbyeshleman@meta.com>,
 Mina Almasry <almasrymina@google.com>, Dimitri Daskalakis
 <daskald@meta.com>, netdev@vger.kernel.org
References: <20261121033215.1020506-1-dimitri.daskalakis1@gmail.com>
Content-Language: en-US
From: Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>
In-Reply-To: <20261121033215.1020506-1-dimitri.daskalakis1@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/20/26 7:32 PM, Dimitri Daskalakis wrote:
> From: Dimitri Daskalakis <daskald@meta.com>
>
> AI uncovered some pre-existing issues with fbnic's queue stop handling.
> If the idle wait fails in fbnic_queue_stop(), queues can be reset with
> in-flight DMAs and completions. fbnic_queue_stop() did not wait for in-flight
> xmits to complete before tearing down queues. And fbnic_wait_queue_idle()
> waited on the wrong idle bits for Tx queues.
>
> Patches 1 and 3 were verified on HW, and patch 4 was verified in QEMU.
>
> Dimitri Daskalakis (4):
>    eth: fbnic: restart queues in place when fbnic_queue_stop() fails
>    net: add netif_disable_subqueue()
>    eth: fbnic: wait for in-flight xmit in fbnic_queue_stop()
>    eth: fbnic: wait for both TWQs of a Tx queue to go idle
>
>   drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 84 ++++++++++++++++----
>   include/linux/netdevice.h                    | 36 ++++++---
>   2 files changed, 91 insertions(+), 29 deletions(-)
>

Patchwork shows this series as 'New', but it's been archived. Do I need to
resubmit the series?
