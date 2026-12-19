Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671853;
	b=X23Ofv/sedOpplwYzkl7iAC4kkENdGbM6sL8d+UDZ00WoYgIqurL/arMm87gBZLYr5nx
	 CxMI7s0Q+rqhA1mTqp6jO+M5+wI4dgtjpUXYls/IKnCb4a7QPGnqNAliZ07NRq0LIpjVQ
	 s5h/KWw3Yxjd+AXz8vFxF8NV6huPaPYvfx76glTkJZayGX0pAd8BPCJeT2k6/8DxGIV1M
	 SU7rwYol8T1IP7jk/fVI4QJCGmli/OXZpElPgppkYYfnyFmNO+FjZV2jmhGCJ/bxGCtgp
	 A8R0fGn43hIGTxrUeKDQwXlp9M2qJqqJZynrE+hpoNFVnXD/wNXiWxRne4JjPIMAkZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
	b=OjtE8CS8IkMNAKlA8y30tVWooE1h0ewQNNjav3bfGQWCXyk512KkbT2mnJ/ufBO62qLr
	 hQmZh9ac48NfucFCKLQg3BhMbkeRiTK0K3kaK3tafI3zIt/4hXnhbOTeqLHSLLDM7qJx7
	 trGDJWMooDEtUAKenBmX4ucsv/4E6o/twyXuI7fPwgjs4ekd9jax/OOol+QMS0T74dFID
	 f0IgLX1jzACgfOnC5fJBA0/mrIf+7chZHTU4Osv3hYzgYwz8gw+D4XBPrRT7yV8D3V3UM
	 zfe5hE6oilRyuoPBj4j5FJ0Q+6PunQFXVRNncX923DDYjaCCYbnkgwD9U8+w3qNHdgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF8F606A331
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 09:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BF8F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQhU0eCs
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681dae74a85so94082d50.1
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 01:17:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671852; cv=none;
        d=google.com; s=arc-20260327;
        b=RZdARAGm6ZupMUGhww643AZLUgARbwy0qSUDljDh25mpvVGsPCjAQa6iUArVJbQN7c
         Q3Tl5qWNG1UQvsglO6ysY7bhdMrU0xBKUyGuBV7y1w6AEsp6Vy8tVE8ASa5lrZ6gfrpV
         c91cB0tqN2iHvKLIoYCTAaN0++9KMMsJtccBcI4JwfU6xsnq/C0mfunhIbmBN+wpOaNN
         fspBKAAPZ918mE8z5A05KllvfGJwdXobFvI9E+ylPCB/rYcEU/Wq5eUgL8M4PW8btrT2
         55dpCSNg0ilYAmcG/ZBx7BuclJiXBxKliiY2P3mrq4mEVRlUTog4wUGEwaxJnQ6owSjN
         /2fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        fh=hFN5DVQJAa901s712nGjmx9fVWMTuRUTARW8PMMEigc=;
        b=RX4blNxTxPBTXkBht2lT1X//MwPABwgwit6gk+TwHisefyoTXEopIQGBsxIXE/3U23
         A6/jkz+EgINpmyLEfNKLeSjqy8BmTM+PsSnKqiBF1n0pIQJzrTh9TOhYxj5rCMMz6zTl
         +zlTV0QZcFrJbi6Dix8nkElL9D3jw5jKnKAaITX+XxZcoAuG3jBoLLPdfy1YpCo8shlg
         VJCNWSKVtP/Sdw81graCv3o8pZDG6g4NTIBmXKbi+dK0hfMklabPBR+p2pcWK1eR5f0U
         YpV3j831YL9W0dbZj57+rYEDWsbIkoOxobn4KfQV9Dw2vkYVQ9MLurDYGwtYddosBKHU
         V9MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671852; x=1798276652; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=pQhU0eCsoRw3vb7Yf+bwEM+IAnxuQeJA/VCJWPDNQdxAjZZhcO2RsveijFeeUOlm1x
         h17RFCA1+pIjtqUEyE8gFeCiBc8/5N50Vuo+DHFo9kTlHhTnRQncgzxmNm5tIPmQZJV6
         JmJ5S1j3Hz4DwaAH3Hcu1PmufMqL0D6/soBr46APThgTAczdM4y1L8bZRCAvnOde5u7v
         wXsPQaIr3f20GYR4v34s0UnsuMa5atp51ZsLDznH5AgnNwmMG98Nc2S7SLrXo6h+VfCe
         OLAXY21wymHrmrUr/0Ze+fwX7diCS+RaUZBO4FhjLwk2CJ4JYaKXo5+v3bfcLT0/y2yS
         rDaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671852; x=1798276652;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u357tYwKOv17L3/FzBcSnn6L5GVKtFMbu0oQInqc83E=;
        b=HSOg2IEb30Zlm/R1/IigcJQgbDUXIrzhwmdJIXpthtQZLWqz/FiB8XtaJSgeXqAx0Y
         f3oQIpaeF9qjXOZt8inz7CjqZllMkfVMLmp4cYEIvYIKQMRUyFLYj7+cfJLEcGhSz9j9
         qCHvzbQcXylde2m+CUNqITYICQk9Ljiwyl7fRBnCPcY+6j8hJnm6fsnopb7AUzQRAUgc
         x1sdA+524K5JSy25OU+1teuQV8c0Xowr0npIX4XPHDD5PMrob++nNa5Qu7If4BPilOUk
         NluT4WR9Pjh+1tJU/+8ISlYXR5X1mGMr68lBptPDHPDoPoLVUmfiuLx6UqXa5CPdkk3x
         0gUA==
X-Forwarded-Encrypted: i=1; AL+hErHFM+J+U4GIR+GGJc4b2lI7B4VFH1tV8246QeQl/HxHBesoX4DBwUfNa6LSbSQAuSnppAnw5qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFT2Tm8MT7KiqFoPDbvRMzGFefz7A9+HyrMxi2KS1ed62phBLIb
	6JFRp2+nrWWzjhXtEsOAC9K1xFqksHh0EV0nHtjLfkluITAjbIwqjb5N8vAolZhky/+3EW7UKDc
	g6WYh1XoWAeOj+eIz8LoTCza+IZh1LNs=
X-Gm-Gg: AZFdTZddg+4Goxfj9KHVUOr4pF3VzHHgEVWig1RwFwEDs5NNbOKBNJfdNsfU7lvXbBJ
	nTyUJafucWW8t4k5K8buh1VrKxPFYyIM2GRRGlpwhtGN+2OaSfm1qcQeOeRNT8ammFLCZyQWIZq
	Hm7qhsWhur4TPDZlW9j7vdv8yliKTF1cmTjk1sBbM3St0g5717mQVQo7eDrxY31CwwNTtm4UrAt
	FCmw8DD3J6OLlSSF3uCIYfuo2tzk52Buq1ArVdJWUT3dHmYZ+vp7CrT0S487g32p4/E75vfzGLQ
	5t7BTZvQOSfCiljdv6vzAmfSNyPP8TpyA0OOZ8cvQ4yepPYNm1hyFJyrjF/sPpZpBtR5gu/2TOt
	ufNAIOI+lWdnTEiVZEcU72foWHUrNWrMcO8KbuZ9gCbCBIxRGOAW18Xq3ScyQzQTfyifZFR+/OM
	R6mWNy
X-Received: by 2002:a05:690c:f8d:b0:8b5:6e9:2175 with SMTP id
 00721157ae682-8b8e33c2b07mr5081477b3.33.1797671852219; Sat, 19 Dec 2026
 01:17:32 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044738.3926117-1-l1za0.sec@gmail.com> <179765572588.382735.10520326073756202851@kernel.org>
In-Reply-To: <179765572588.382735.10520326073756202851@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:17:18 +0800
X-Gm-Features: Aa3M54oghxdKWKC-6PU8nXfa8Lx9FmvCeShVNSGzOI-q2gBIlW_fOpzd76McjFM
Message-ID: <CAAwbnpfQzH6Xt2M31xgR9D2fqYTUE4a9yrnUrpwoqj-VorW7+w@mail.gmail.com>
Subject: Re: [PATCH] sctp: include the last complete chunk header in OOTB scan
To: netdev-bot+sinfo@kernel.org
Cc: marcelo.leitner@gmail.com, lucien.xin@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:48=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
