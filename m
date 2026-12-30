Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663630;
	b=Fm5WW/pQUdpg/obP/M2+ibv7+V4oOBT7fEFd7yyyfy7pcyGJqhwAz8HLolLji10A6VXp
	 fXLArSvDAjOTAK9+o1BepAYQIoioe999de1aOnSVqITnAuh6tkz/WsbxMb34vIV+VkSf8
	 lzYKVkl2VQChk8y9chbBC8tw+mhxvc4fIdiDCJa4EF5jj5ckoHDMX4kcmHjyAK5L8zI4L
	 4PQV+vRgJQvFnCliPVw3Zogtmuh7eK8SmpGMKz9nC61fscls05C5+Znj9C5wCn59H1Ldu
	 hh0WPysTa4AlQextE5a5Gui5oKSgnT9NzLlJ9PD6EZcmH+KfSIm6NIOX5m0AWyQ9I4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+m8noGAyis60QZYJACr9F4uZ+aMIsQBTTS/LnTMi/Ks=;
	b=haVsCQKOI3YYQVUEaa687d/+GMgAkZPIt2Z8Sk7LudXawUTAk9A+4Sq+DXl2JG3cOpod
	 Id9skAHnSL34SMmZcY70UuDe6ASqQtHIbjfJG1hxeyJOHrTFvQ9hLnmWzc36+Tnd9XNtE
	 s++CsJzlxCdiiX7lzMAJIgX79DKpvDP3bC0qItpZbZa0F58R/RgCKIFr80KTyHbIZmhtj
	 4sUkoTDvYQLb97mmXxo3/Ww3pZy1F6Gmn0eJN88MJiOKWJwo4tpYIz976NB4ws2dtp45N
	 P8wEIX7jIqPdt0m9qQ5v5Xks+k+w8stJGS2C0NCvKkPYqi3InTr/aDNHd6NhQYvL1Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TB3CjR3s;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B9C606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 20:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06B9C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TB3CjR3s
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3b1ef79so3951923a91.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 12:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798663629; x=1799268429; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+m8noGAyis60QZYJACr9F4uZ+aMIsQBTTS/LnTMi/Ks=;
        b=TB3CjR3s8y/by9/EUkKOGa4sSjHUTUm1VAZZ3T2XY4frdI7CNjbTYZ0hJHqIqiumQl
         IWQzeSiLRKrc4xpmpMAFr3gJsYKS1kG7HDpfakAWoGPk2YjUUwfDxtcieF0khWmX/zms
         kj2KRWF9wrN6Q+UYdkRnTFkhA5MjuGrbnh1eDEqoViw3lR0BZCpz8/eGGhtSkE4BkXtT
         V45sqF/acP5pC4WBoBFfj4pcufLQGloSXET9ctiQOfZOH/inmSPG9+VzGs5sNIHGR88B
         5+0n62I+8YJv9oEjIosq1O4HVWSIzjyi8iRb8M481CT0BUE8Ikodjw6e9Rnl/SE+Ke46
         xbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798663629; x=1799268429;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+m8noGAyis60QZYJACr9F4uZ+aMIsQBTTS/LnTMi/Ks=;
        b=Rp+aEzNMpc5/m4syqOaqoHLaRT/XOa7kSMtmWp9EA3N3ABq3jCEJV2vEX8oV1kyHPE
         aPmrQhiR/LHqtCALldf7aSIxpQnujsD+Z16JzwxpWHQW2Yu4kGq0YAMNWxonWVGN6hG+
         6t1vNOceWXWBYBpVOAEtWWRW4I3rBSnN9Yq2udgqyII4abJuNuoWKNRhsgFfogmuPIez
         oRlK7JMlwHcr0+lInQxr10UMVprM161MYwP0mPYSOGS31zfIfLWf3LzzsufIeHDf4nPI
         Y7LngHo7UQ2OzC0I/MKeL1eaMNIcjGGwo+WKgEAHQfRxT+hUMQyxoCnr7ckfYeFEw3cW
         pDtQ==
X-Forwarded-Encrypted: i=1; AL+hErFJegXwGpp1OtJ/optReNqM2tDI4ZP4sZWYXF8dhGw+tmurV1SLipGjCA4picebaJNLv+U/E8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt4A89Cxw/w70nGh1OSwCiiYps8JPdHrGReq8D3BSWVCBHUe79
	edhiPDj2qv7r9nw9RjuUyWaPWAaiamN3vz4qnKpZnhIdVywFKiBZ5o/A
X-Gm-Gg: AZFdTZesR+kFJa5mBYOIVAEuzoeGHKLNEWpbiejCrBPdfBtJ33uQa6rCj357td1dc0z
	Pc8Ibw/HEyfhrhMwvdug6Oc98BsAf1JhnNxz/VsuJDlTTSQaleqyceBMZqU+O7rRZ3O0EPD9nNQ
	xKK8KTF7GSDPlOFYKCZaUBMECuwO/z0NTaETUak+TaYvMfMMQzn72PmVyYxZbk+bjN3wh7qXM3J
	XSr1FatciPmBd3NT836brPpOxNU5yt+MIewwyUdKV/RHJSZJxpXtZu692gUmB3cBA+pR9AZ7N+i
	8v1NuApMTDRy5BELiBQ5jzVczKe5Lr80Ed5J3ocs2rO8fVSIpNjJDAoq3FAeKpMgMGaEA7PBkYK
	gGrGTBnFaDbpSebtHKrYKAo5NLLKRNzQH2ZoApWYLt7pgsgx2Y8nMdm8+RKCx+6YGoQAFZFY8WQ
	8ZFIJdVbNEkyeSwmi0zVanXTGNNnC8REgu3+v1ytQTS3kBeejB7Nmp1B1IuPnEPEUzBOx2eCLSW
	T4e8lj/DOMgnrkjOf4DU5Y2UVuwpOp9PheD1xGzpdI0thNX1Ms5/Qg1ecGq+dN/TazcQsoUtjkg
	3h0Ouf5/BmWAf3Ll6B5NZV5g74Ljeef++zF2B+hXQBWeeRn5TkhgIutL7/f4VDS4ag==
X-Received: by 2002:a17:90b:2547:b0:3bb:8582:d37 with SMTP id 98e67ed59e1d1-3bbbb44de22mr19971175a91.19.1798663629163;
        Wed, 30 Dec 2026 12:47:09 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm56671523a91.17.2026.12.30.12.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 12:47:08 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Juan Agustin Niccolini <juanagusnicco@gmail.com>,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] l2tp: fix deadlock when a tunnel is routed over l2tp
Date: Thu, 31 Dec 2026 05:47:02 +0900
Message-ID: <20261230204703.52-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261228083846.631-1-sbfmt06@gmail.com>
References: <20261228083846.631-1-sbfmt06@gmail.com>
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

On Mon, Dec 28, 2026 at 05:38:46PM +0900, Minjun Choi wrote:
> l2tp: fix deadlock when a tunnel is routed over l2tp

Please don't apply this version. The Sashiko review is right about the
critical issue, and I could reproduce it: this patch checks the address
family of the socket again after the lock is released. With a parallel
connect(), an IPv4 route goes to ip6_xmit(), which reads past its end
(KASAN: slab-out-of-bounds). The code before this patch doesn't do that.

The two issues with high severity are right too:

- A large packet that is routed back to its own l2tpeth device can go
  round in the queue of the device forever. This happens without the
  patch as well, but the recursion limit in it doesn't help there.
- PPP sessions can still deadlock between two CPUs, because of the locks
  in ppp_generic. The changelog is wrong about that.

I have a v2 for these and for the smaller ones. It changes the same
function as "l2tp: fix UAF of the tunnel socket's cached route" by Juan
Agustin Niccolini, so I will rebase it and send it after that one is
applied.

Thanks,
Minjun

pw-bot: cr
