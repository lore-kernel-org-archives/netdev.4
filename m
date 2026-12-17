Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546571;
	b=4Wmeo1O6NWgh+Sf3Yp6F2JKq++U2igsDTY4g5T7G+WTlCup6dRJw1KNz8tZs+Wew1COt
	 D5vh2iX3LaWo3s0fjFVL1OT/jDDZ7B+Y+kixgd1+dQKhvDXNP0yK5dAw2V6BrBsGEo6g0
	 vrj0BX5AtXZjGYSlHHBX3vEuS+45+V41wf0mYetappGaMoNmgyd/z04edEWcquoilcRsz
	 UMagYFQBPJB/JKz6B3JRbiv2iw0lFBwrIP4e/PDSSEvvEkMfuAVL+2G3a81F/iGqAH/V+
	 m+4UcIk8D+AgJMgkSBIehKw8V2VFVabIa7k4RyIqfbZHB3L2Y7TeJk/9Nz2P7zwhVdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
	b=qnliSscTtHdKoLnqtP84uMbGp4EliGxQp8NOgFLk2TGRjY/6+62puLfUhCo6bI2DGDow
	 0DMliq/ENt9SJfeRb7DUqGOYYdp5PXpcrRK6kZyKCUTvQGTOqNCuhBzJRLnWTEyAYO8sK
	 cdZLVX2zjXrYjkgkZy9U6ZBRXejo2nBvVrsdqj7HMwdON5JUkf8aebq9W0U+7us9XKu0H
	 jDix47NrqGF18mkKI2ugK+gyLD2pJXbU6KCQoY8FuJ/FIO/fSs7SI2sxrphUOjsabS9jr
	 jC/oocEgbxOLryUDVZ+0swFeVxqKuELrnkIrKgMLJygRJhKyXDCXVLg93N2gUkEtbMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3tZ3i3m;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290F6606A323
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 22:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290F6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h3tZ3i3m
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389f28bd89eso184308eec.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 14:29:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546570; x=1798151370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
        b=h3tZ3i3mIs67+Ke6F5IWxZEIhRNptwEF7AtKG4aGyHYfa7dZIaJTZ/DjvIn/7etUmP
         JucuICo7cs63MRNJQUPeYxs/qnfwZrMoU0FnFGA2vzwMah3dT4UrVwd9bvloUwKa/QKJ
         EmO7C000ClpkMZWuII1uTmVydOmkHtm4DMQNUZJYAIuQjuRrqKmxZeXB+OIq5MHIeex3
         fkHejHN/T4N3k0dO5XbNKgaRTIZKoYAyU7+/7hhSYB6tyRhm3TA+YcEVHH0WZ1j3NrDh
         yryp6xxZUdFeD1vWt+fqN+RFAky+WGKPGjF4fln0wtUk1rFkjz1Ix7Eeuunb7CoaUxsl
         /dFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546570; x=1798151370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+e1kPIieSJ2UlOsWxNSNvIrTlmPEZs7D1vHXfQ/yTOQ=;
        b=w+16v0ru0EOGKCy3rjK2Oh2vPY4WxnU4wJsUxDpuyGPLdDNpl9g9bF7U8aDLZ+usf8
         dGQ7ikHX2zA8m3WOcsQJyqUgSX9fXqxh+yP+H3qw7dBpbkTQVqEjtoigcO07eH+ydhad
         DTXcGrueRB63Zr2XAPNQLsgTI35Y1whkP5l2Z9kR7Vm1NZKNS+k2DVlHBT7V52YoJdG2
         odRbJ/Vc4zlkUwHUWYXz3IRZRXs8ov+gqcoBs/CWVYkjdbw5tHmdeDImccK8/IX+eMG+
         8dli3UMo6QpAndPfSWu/UScJlLB/EAFSJnEfL/LOk/gDh024/ydn1QsY6DYSxo5oJ7Qv
         uxDQ==
X-Gm-Message-State: AB4q+uFIrtxmaqrX3FJ4LHbZF0bZORv0k0TeciOM6pmLWTDktjm1C8Vi
	OdALpr+95sjNvgoI8ibfoXEw+E9iulykUuFXRmedMBrs3huQbMo7kZzU
X-Gm-Gg: AZFdTZd138jf6DTsLje53kaLHSjrf38CbO+GyPoNSNc9GeL/NHA06OYUyT80yb1cG/v
	sbHrOR7xBVkOrealclTi5ByafbYDj7xu1O0EM+xvId/59ctItgUcTBOAV8PZAPD2vhEdkirsMAh
	c/AOXb5W7tFcRTnfF7rpnwMxiVKI325CDChhjATQNS/e2sUpDeVJmkUxcaEL71gzb+BeJ7qbX24
	GKfW8xr2UVk26JLSgB2t2d6JY2vKRTSThCFIfL+z4+dN0Oyizy1g7992zYCSQ1yh0kukBClobjs
	/eOff7JwXzzrAQVrH8vjubUxjcHRyoa6Mf9VTRuaGSQ3HvD2zQhxgBW/SGGwGLJ2fwI/omUKngM
	NyExAPvIWlLd0PaK2f3e9XLr2swoQDC5WyMkS7D9H19W8sCxQm8oOvg4ax8FWfVDEHIus6nkrEQ
	1m9pS0WOFdWu8lkBUwW9Qb9+N9HfJNkR/ORNT+ZrLILmzeawzgW7q1/apyArsjeyX2Yqr1URtM4
	9JXfVfTXEjwjB6oOBElXNwxelpzXqvaLCHSPuJxxJvixUFCAq8aqYhmitRUOW0sctgQ7Dmis2SJ
	qhzQQJd5VUUoFV7TnwnCwb5MfdTpo8853HVAa3wA51owgURmgbv6tr+gwG18ggBnwdv0ksYAtyD
	GakwK+iGnh4mh2PF5SxhPEg1sspOrlRKuM5yf9bYFPdBihy63viLiVTZ8
X-Received: by 2002:a05:7301:618b:10b0:35f:ea17:d171 with SMTP id 5a478bee46e88-38a72596e6cmr3673052eec.2.1797546569993;
        Thu, 17 Dec 2026 14:29:29 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm24283382eec.1.2026.12.17.14.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:29:29 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: Re: [PATCH ipsec 0/2] xfrm: fix BEET mode output writing past skb->tail
Date: Fri, 18 Dec 2026 07:29:14 +0900
Message-ID: <20261217222914.131286-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210001648.1707-1-z2ad0nam@gmail.com>
References: <20261210001648.1707-1-z2ad0nam@gmail.com>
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

Hi Steffen, Herbert,

Gentle ping on this series. Could you take a look when you have a
chance, and let me know if anything needs to change?

Thanks,
Sanghyun
