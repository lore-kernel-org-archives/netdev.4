Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612219;
	b=gGBFFKjfZz/su9Ca/S3MAke29W2HMnFvIjqP+/N4A08Ap9fu0nZMD2N67AMtisou7GTk
	 4Ao6Z7RMqPJGUoOFcOIle2V7NdAOQ8zx4vgy6JDC/upWNZEbPAQ7DwwMUmMdJ0cba0dTL
	 pjxMwNPQSaq1VZ0UsAck3ZN9S9O4P83qSw+nHU5zBQvK3MjpYfhHWmgVOXzE4bP3IgMiY
	 7IglJ7WT6t/w00gallKt+dUhEXosQ2k5weo3Sn7TJVfLUm/rSLpXLAj76ckIHTsY0jMVL
	 vnaqaq8LGpynQGULfyA8gAbMbCYEV/SkmWMZdBYz43s01h/3HqAZlbjUt2kpX0ZBw3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
	b=hKXcefDNu87RIKCyGF28FblcD3tjHKe/DvU7mNhg/lbpJNxaOmqRFisBxVCZrvjKioLn
	 wWYEJVIv/+7pLm228j9On3xS/eAF+gS1Yig2Z4nLM1pzqFcroVeZzT8npqyGHlGN1+4fs
	 glRXAAr1ZXPh0n+S0bnQvX5AtRl+N/lU71Dtc4pQ+NCddZoP6e4S7vJTdaWdqdt1qiUKu
	 sar1CIFP0MKxUHbB2v8sFBED9TBs7Pn0yl2ckMYM08caBhoe7GiSImKc5mkb5LRzcmLBs
	 YxKRTTpoD+7eQgPm2O/nksJDL7HsnmIehDdMSWs1bhdfEwig53T07QxUcPlIPlHzV9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bBbJ/WoB";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB836606A68A
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 16:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB836606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBbJ/WoB
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so6166042eec.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 08:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612218; x=1798217018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=bBbJ/WoBSOmGEXEbQ7HTZnJqYdrdgfh/EsOhcqONz3PHlN3ohWtkzACqByrLs8njBe
         4MQVPpY3mSLw1+X1NdwlY6L9rQNXxcw+D5bKypKVSVeuB3nZr/V/K0orUsd2AYGkvlRu
         D7WJxxqBT841Unt2AOdtWbwLD9p0ocgLLMYLjXO2Ph2cMLX8l99paiLq/6qWjqJnYDkg
         fGum+Zl2CgOlphE9BMAfCSp4/mfCZYbeQs4JIoB6XgkXahCH5XEIaXgzsTpzg4spQHkG
         Le1qxedKt0LXFe2R1LFP54Fb9ZaBSYR21sjdHHvZjkkMqgpcrwm4ve3KHHUhRGL9O4Du
         HbAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612218; x=1798217018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O4WS0BhFIf4ukvau7E/+2mdYuCk5uiB6MF8gkjT7uNU=;
        b=WKzXMD4U49+Q3/b3/CP6HO+FdKZTwCmDQ38BuD4+F4ytSV5LlLXAZCz7IfU6oSz1aJ
         ZsVIG1aBk5VoBskeeyPj80BPqGW0CV7dNGJI+Pj3BwUHecnFX/hWfOId0eQh5kro0kA1
         c1rcYi2/JNsAOX9KykeseplS2xK9qvKyyf2dQJ3azz3qPZlaBnvvC5LIpKzlDDVG8tSp
         0M7ifulkZKeVMCeQwHnla5xTND3QDEAq80e9V/a/z002FTXdHgFzcHCYGQRiVjMIn7ho
         cy8MCHWDYmsXoC0k1z05DSl/i7RH2rKLvQPlcZoHmUj0+B5ygaFb1mrt42ihAgl0aLRP
         vhwA==
X-Forwarded-Encrypted: i=1; AL+hErF/Tq4a8Lqj0GeqDzY95XfLjq+78JOhvuihRNNSi0lT8ruPFcJNHfClUr2BLTr2APsq3ZZT6p8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBlBKSGKyZ2aYEJC8+US+8SoduCDCpdyp0oYiQe+Gwn0GTVx8K
	bUoq/ezgr98H+KkhYJHAG8xMyFM5uWHOZZ1hDJcbecUF6QHrwFh4Nbu6
X-Gm-Gg: AZFdTZc4Cf2IifEwHv3y/PaQdP9YHaUzxEF/WWHYE+M1ocsqp9Ubxt6+QTqvR9IriZ3
	r4fD1VlXS705+Cb2SCBH0YTYCLS65O8CL2PYqKDnyLI0LH3cTbGNSALK6/WyWTzO19TOgWzX8e/
	nrmE66GBaLNRDJcFRn96UxmUEH+SetNtkR4oWyhN5eUqAwe3GHQa40cjP1AqxzX8NS5b89wbWA3
	mV32uY2fEWfbSEukv+SdaQ4yjHn8MF2uasxp7yQnADg2ffkwoLTKlaS5Q4vbrDuSt14ZMWFCC3o
	f/b/q+B7NmLue3LgcnQET9fhPGHMsSehCIj0YoCvKC1kK+Qm0WC7p5P/+Xd3rMMcy02KGD7WKYM
	uBv1EHAQVLKzeTgTYEoRQGkirR/xksstQaFdaPt+RKoaDPvdiw0Pzikr9k0x4Gw0P1lJx1D6/ZV
	iIykhoht29vd1TBix80qKoNdSRAtlNaD16V76YniOg6kL+V/ZgXv3oqbji5/SKOAUSZroWlmzqC
	s2kWv9w6Sq+SSEkxBcqmS9x1XBk9NyqR22mM4OzgOeC755Cbz+kgUJE1Pyi6noEtMIN7+EMk8Au
	VnwifdOase1v4p5hNI+nNyAFiWo3YjQB9P2jL6WfZgeHkNaIiwINPstwPQUX
X-Received: by 2002:a05:7300:80d0:b0:389:c26b:7cd2 with SMTP id 5a478bee46e88-38a7262b7c8mr7887891eec.28.1797612217679;
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm29452435eec.20.2026.12.18.08.43.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:43:37 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	oss-drivers@corigine.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] nfp: flower: fix qos_stats_work deadlock
Date: Sat, 19 Dec 2026 00:43:27 +0800
Message-Id: <20261218164327.275048-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179761065819.382569.7071826839439388289@kernel.org>
References: <20261218060909.55086-1-xyangxi5@gmail.com> <179761065819.382569.7071826839439388289@kernel.org>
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

On Fri, Dec 18, 2026 at 04:17:38PM +0000, netdev-bot+sinfo@kernel.org wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

Hi,

Here is the missing context for this patch:

- Discovery: Found by static analysis (LLVM IR lock/workqueue cycle
  scan) followed by manual code inspection.

- Reproduction: Not hit in production. Reproduced in QEMU on 7.4.0-rc7
  with CONFIG_PROVE_LOCKING=y using a small test harness calling
  nfp_flower_setup_meter_entry() against the unmodified nfp module,
  which triggered the deadlock and lockdep warning below (and no longer
  reproduces with this patch applied, including under concurrent
  add/del):

  WARNING: possible circular locking dependency detected
  7.4.0-rc7 #9 Not tainted
  ------------------------------------------------------
  hqos_del/118 is trying to acquire lock:
  ffffb563c0f2bba0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}, at: __flush_work+0x21d/0x560

  but task is already holding lock:
  ffffb563c0f2bcd0 (&fl_priv->meter_stats_lock){+.+.}-{4:4}, at: nfp_flower_setup_meter_entry+0x35/0xc60 [nfp]

  the existing dependency chain (in reverse order) is:

  -> #1 (&fl_priv->meter_stats_lock){+.+.}-{4:4}:
         __mutex_lock+0xa7/0x1090
         nfp_flower_stats_meter_request_all+0x2d/0xa0 [nfp]
         update_stats_cache+0x11c/0x220 [nfp]
         process_one_work+0x289/0x7e0

  -> #0 ((work_completion)(&(&fl_priv->qos_stats_work)->work)){+.+.}-{0:0}:
         __flush_work+0x239/0x560
         cancel_delayed_work_sync+0x69/0x80
         nfp_flower_setup_meter_entry+0x52/0xc60 [nfp]

- Hardware testing: Not tested on real Netronome NFP hardware;
  compile-tested and tested in QEMU with the harness only.

Best regards,
Yangxi

