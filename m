Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796962947;
	b=Ab9WcqGDclpS4rXKjm4Zm/4QloHndCj43w1i+JQxrNexIDYvcZhH4YxgFyuDoEe6TERj
	 xmcgCrPn0QmdTAvlFUbmgqIswbhg7QBtwRFihe57oVAGRtooe0B2pkKiSeGnV+ixCHTKc
	 2mrBhQ89HawhN266l+AI7v6Vqvk7cY/KqX0ixroUoDBIO450AnalKQ19LhnmwnZI7rDzd
	 2TpMp6McqhPwnt+HPTBVd3pQhePSZo0BbJa1WoDrZRyUIa/ius46pfwMKRKQ2pKOAADod
	 eWKtlCQbTZCFcQ217Nb+E4GevNLWqotCKh50q6jlCH1eHcQ5hjGRL18+t7/W/sv/S2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
	b=XddO3DC2uXpyvjDsNfVtNi8djbhF1PGvyEIqsqAk9KrWbaZXkP5Hn2ObyPPDU2HfiAuu
	 pC62tGfCAH8VhZ9uWC3C795A6fPtV+cL47PPcVg8qhyyser+ogWZnKdGGLuFKAoh6oTVM
	 E9y5jyGgQm1TSBJsAhZQtKraxhIZp2VK0LBgzbppUV5E3DoYZjskI0natG9255s/+t0dD
	 dNjs75c/A3ev6+Ftek3YkqqkdPAp7RGOkiKSBFfJVGErykNDbZkhq/IkqmYAS7ksKn6SX
	 oyYQhFDJTFrS0XLR+bCQ/lQ10RsWM9o+HxeAg1FM93xDq9f2lTvS6YCOpeRP19pfygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B71606A327
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iz2INOaP
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7db135ccd09so122528137.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962945; x=1797567745; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=Iz2INOaPB9elBbGpkRe/l4ehsLL4ZWmWmSZGlzR9av46uheBrcFNfv0tuGXcGifspD
         xki3xWTRKAGSwot1fOVR/49CZR8ktCnMYdohJ29b1wu6MdWWWhtSMGIAdrY6ecFHTCi4
         Y/I+TraWgxF0DQhk2tming00TNUg0xxuOQtVCzOwRv/0/nWYUecKaUJN1pLqXrtMV5mZ
         ZpqOTcHJqSm0W2ntyatgpRWrnpRBA3Tuc0jbCZXflTLAkoEcCRlyIjL/IEWXCFvNds4t
         I4D4ik+0C/7lOpOtDd54MuuzAr4MtA4WqQSSJDxROKuG+XsKtnn/Tz+3ftndxB1kNxJ0
         +sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962945; x=1797567745;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7Rc7l1+f++2SlUcYMW72BDE/tqTiVxa3ft8LEU22ew=;
        b=SZoft16WcFS/Xn8ndrhyTZc4Pde/7m6KV+c6UAJwXZYq3QzvJ+h4/YFkoVLbKsEeHh
         CMQIOqPMmnH5ZqnlS8mPu1D4z85Rm+mcIhfKuqnjLQQ2IiOYZ/AYbdrObvPkYEoQcapq
         ZvNSfUePWV0EsC7CXuVnTeoGgb/aVsbF3Lvkyr4a5XTfna1PYEAaRNlViqvwsg4SR7GN
         spsl88dlm5bpu/UTFMhxodONR/fsJN8o/Dty3MQeRu3zZlbsx58B7yUmQ+s4U9aRo0Rv
         J1V5hAbgp8ffsTXPAAbcflFm2Te5pS/KLwrVi4byEEKp0vZr/7pO7QRRcwUDX1KfjfeB
         RwIw==
X-Forwarded-Encrypted: i=1; AL+hErHuN9TDMcB/bRWPPEpKMVL8e5gAutd+l6cUj4qlZDAnGKDzAT+2drCUiPg9IX9EyISasY9O5NQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhiEle11jPbqWhYZgb467k0Z5zAMgeKU8pIwaw53NunnntrAi6
	9DmAksjR/DjHo4tikgy68x/s+W88asjn4Wy+4hUZrVx5QFkg9B1NTftI
X-Gm-Gg: AZFdTZcCWb2+NUJidfayNEP4S6bNF5Ay6qMIRJyywGBD4mx+/zVdjXz5qO0AM+5Ujc4
	B2Z6BPjmJeof/NA51aGHTtWBAx8G3F3a/Gd+sBYA/VnTy9ILWG3fWexRoqraD4Eq8bhF/Tzlww7
	bziP6J8vO5UreZLnj0z2OEvZ6+xmGsat1glW+Vz2/hi2XqCMjB4Fw6fYQipMY96+bOmk+7e7SWB
	D+eMibnj6D3BdogDybxQtDnIILkizc7tcLJBZkEEABk4EVw9n1qupCNp5hxtYCrIxm6yepQoRwP
	0reyS6O3fsskZtbQ3kU0DN1bEosC2wjLCvObGFh2UbiB92l+fyarB0YW5abmZrrDIqiUPeVGxNv
	QHg8AUID0Lo3tRH4wWchk8x5hJOUKDJ57cO2IiExX9mg/rOVhE89U6QaD1+ik3AZ/V/91l4eGFl
	dSIaVxO7TlNgZP83dY6XPO4+F0c92F4CjGJ4Q3/u4RLJVy7xO1oWOLJSBmn2Up3nAuflXYLbCo+
	FAv3dYpoXUDJAKu0toS8+5wsOqcumYLZkgma2J0fWoN4xUqxy9jzmTzqS3CJBm2WMLAm4FWqKa9
	AgMqM/OlmQExO/aFE6Ydn53zq5+pUaDljAdGxbolqTHJ33EjtvNr02pl00d4Db/p+jYxR0hyDII
	aFtIxgnGwAsJ6QO2qgnKVWX/WqgT0ani1Avk=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr1194981137.2.1796962945399;
        Thu, 10 Dec 2026 20:22:25 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db72e4d60bsm576996137.8.2026.12.10.20.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:22:24 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 20:22:22 -0800
Message-Id: <DNHM77LQM2YG.39LDH8WJ0AC1@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
In-Reply-To: <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev> <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com> <dd5c1c7c-354b-42ce-9e71-25c76c044a75@linux.dev>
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

On Thu, Dec 10, 2026 at 08:11 PM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> sk_skb verdict and sk_msg have real users, so I'd rather not disable
> them. How about disabling only strparser here, and fixing the bare FIN
> case with Eli's patch? The rest of the table is not strparser related,
> I can resend those fixes without the strparser parts.

Can you disable most of the sockmap and keep sk_skb/sk_msg only?
