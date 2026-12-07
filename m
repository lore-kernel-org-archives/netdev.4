Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796653244;
	b=4c4vP49XzmxTEvpMEymqUT72gWWrHH6PoOfsu/RC+cW9X0296b4qGSVB4GeGVkqCxxhk
	 mIC8tldXuCTF3NQJS37CbgXjCmL/A70l4NtW1k6TBp1EeVldHPSDnHSYNcdCHFjC0EQ4I
	 mR/33Y8ZJhfxI20bku8nCTjdCe8fk3W8kJSXmqSsYWlcZrXAnmCL0MivW2yn0epQtRggb
	 CyZW+RvXnhhV5FSqmyQcaB5sSQQq/0rWsABRyCFPhWWx6skD4W92Sp9ix2x5croDvRmSN
	 1KPq/82judlSiGSuab4XvXzGccO/TbOxVvrNJZ4QNTqMPxDTxl6+WpY0R9e0pTMjtaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
	b=s9JgtVc43iKo5lDcC0PTxRKR/ZKCvP7Uec9ihLACBu24RPXrVMrXVatx5RtvOEwuNtTo
	 WsUJaaw3kJTu4jmoCNu0tuD5NpSKXHRiPkGkhfOWKaW3P57auIIx/Jsn8RRmpjT/stAVe
	 Kwc10VeQsajpMUNVS+ZSrTomEh1akR0BHUL4lDfFux7LHihJGdyAYulDZARYyENcgc4Lc
	 nmROJen/UPNRrImr3/YqW+av8cgpUF1amGD37RFSv5f9QU4PeLF5RLZt/rhQ3fzxw9+5a
	 oQqWuCXlY36p/MXAJGzE8JiTpT5YZl6vstqQ4w2YchtRCJR1lG83/6/hyDC3BmQjySQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23630606A321
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 14:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23630606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=S72Qkgrx
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so554970366b.0
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 06:20:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796653242; cv=none;
        d=google.com; s=arc-20260327;
        b=R6tzUxYQgWGLPP1VQe3wByJkaiftUy8DiEu2AyFVkHOS2saJGuCogbpJ/eHGbcjkXN
         6fXvB52En8m0+1TQcxrkPLiDWZG/HKH2KWExsScI7LzVGbahGoP98srADxOtcWOb0YYN
         GMX5oLvX+gn804co12zRhEbfGJHf9Sw6zPRLN5q3VeqKAnTTdfEHTwh9zWiUN4J9zAsm
         lR2ys713uEdf/+SbWvswmOF/uNE/CNqyIgTtvc2exTsF6LsaWZkGHKl9x44qSsuQmaR8
         GrgNxDGWweuIVC2cV+95hw4WLB9sj3zSwB7WHJffyqghd9RXlYXlYXDxmiWO/vjC6kzi
         ppnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        fh=lagPEwRvzAZvjx8T0JN3Wzn6hpaW2E34JrOwxjnW0os=;
        b=CyIgKbdluWOCeQ7+e91OvQ5BPsqaVFnPy7+2NOiyMmC+cMD3YTBhm3h3gXVoM8AiOW
         QOEcU8CCJukRwSGwNr0SlxaSzfvWYrNeUnLvVl0rBZWDBTqInuxPF2ylstJW8D5eEWRF
         TwGXYHC0TT/bANzjwl7Oi5ffstiRboioX6RJ2TFErzRv7f4cTwz0xTEvZp/giwRPRIno
         ZVibrw5SMDXeNWHF/alJmxbuWZ2gsCfgteUE737uQfUs7m5xbst2RUJ1cB76l2mWSyFN
         LTRtKcI6zkK5BuSdVGt62oScp3dngxNos8a0bQJC95BsyQho6E4rFcow8bHGIOZuzEJt
         EuSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796653242; x=1797258042; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=S72Qkgrxx0z0RiCYV+eqIdrgb6xMMBnPvoJ/AG1nbnAbDtL78Bn4fbg7jproCPsymO
         b2fS5qGEakC0H88pbynM1aJ0ULm+EZg8Bf9FA8A8itAU3mzL4EbDx+rSK9dC5j1ZIViQ
         GbiNhhL4dBBMvmxq600byep9Ta0SxqlXtxdeWIOJ5mQpVTn8BY9UK7KrlzhHL/YoFSB0
         bi5eNj6Od0rSYqCvRZSzu3RbfynTxurrjb4XuCKH74hwlQNkAXrSVUy91oN7W93yb/9G
         uqL79IYZlG+J6uX7mjLQewfdvQseAvnnDPBTaeH6twJQ+DUeXr0/67MRs/FbGGPz2LZA
         6Hmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653242; x=1797258042;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KdaqtTC4JcdGdsLBQ1LfYjYIJOjGW0UyCEAkqjb6gSY=;
        b=E05nmhUuy95ngc0JBzqukO78IJfqlYJJ3jvoL26X0FmzmmaPc/gJ1qK+14YOkepvQe
         sYtLWcpYoNtANpmkfuzSAMmqh/BvQ1dLiJg23fgDVJ+4GlDO+MSm0EmwN5cc9rfOSTCk
         iZjYK6xr7UflRksB6u37KVo9JPPg7Z4qdPvnVCOGy5fvC6/LEiIQpCuis738xRPo7nfp
         sFhv6r4sM9xOEvj+6D7m60Ca70DkWzHHdvjgN6L3UQKe0y0ejMae8GiJi5ZwuNqOm9fo
         5yE93Tt2Oyfp9OWQzUrOLPvW+fzw8RdgF9+Jq9QTaTzMgnogu3tBiiDIq9mMs6ArTz7h
         E/7w==
X-Forwarded-Encrypted: i=1; AL+hErEWgqiOWfwxKtLD5Vk0PXBsaKnocL1hTYVm0XJGtzcPD3X1RBIaJFFaAyHYSz5uF+Ml70XR2I4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Zx3gCfFvUGbvvIqM4qctoUTGOH/YkaF1M61MKmDQkDoxtikxj
	jnIVdg1XMMUX0gly7/Q+4EzImX2tjfkdoUps6drBwU8U47C4T0txsXxYQgx5AAjw1Lgk1RSced+
	duCtWGpW7+veMX77Y6U1IGLOW3mMMfaQLys6QPSAuJg==
X-Gm-Gg: AZFdTZcr+Wa9QKHko8a1sfpbMmxWz1O/o0zR5t2p6F0T6UWnEZsWysZHxeo0x1znT2r
	Qp+PTy31dCsHFKtNXF5idyUE8rIi96h5gLAZn8cC0xBYROGSedO0YCYnj/++Xv5nSvUCOQT/rhM
	qhRpR36ODOKw4u5JBACb29kYBMLmfo1Nue9N2M6kmxCNkPQtFuzYhWjztcYjSoNnqQDGLMU6doA
	/5/maqvlbljsp8sPs1rUEkyKoQz4NrKjX9miyZasBxjOsgtwroKT2IR6+eRkgOU05oTJokn/m1c
	AzxGHEl+T6t4C/L0HC/8W9hNstlwrlqFO4cUk3qDFOCaNq5o7U7py1/xQFQLBlUayr5t8KQhiLp
	Xxrz9wDzawtVQ4PVcOgI75wmZnKRSkpQY8Ak=
X-Received: by 2002:a17:907:9603:b0:c51:f967:649c with SMTP id
 a640c23a62f3a-c52624e2ae8mr744167666b.8.1796653242237; Mon, 07 Dec 2026
 06:20:42 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104236.4179425-1-rmustafin@cloudlinux.com>
 <179551712630.3135.52212996809224784@kernel.org> <CAG6=z5vW4aPe9f5S_8m73oKvEkxSZySc7tJJo_hbK7F-bL3ZJA@mail.gmail.com>
 <axZykZJDCR2qwSGp@gauss4>
In-Reply-To: <axZykZJDCR2qwSGp@gauss4>
From: Rustam Mustafin <rmustafin@cloudlinux.com>
Date: Mon, 7 Dec 2026 21:20:30 +0700
X-Gm-Features: Aa3M54p7qfUDGfUOxN-BdcnZLktbFnPjNbZwDu1QJ1oe8GsNGU4Ek2v-KwvbuW8
Message-ID: <CAG6=z5t3qqUdcQLu0sf6gHLV+4bXHQJGJvGn7rU_f7iFoWpaSg@mail.gmail.com>
Subject: Re: [PATCH ipsec v2] xfrm: use the frame's own socket in the too big checks
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: netdev-bot+sashiko@kernel.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org, netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 7, 2026 at 3:47 PM Steffen Klassert
<steffen.klassert@secunet.com> wrote:
>
> This one was removed from the ipsec patchwork with 'changes requested'
> before your reply. Please resend it, so we can track it properly.

Resent as v3, with how the bug was found added to the commit message:
https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/

Br,
Rustam
