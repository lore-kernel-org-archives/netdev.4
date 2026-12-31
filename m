Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703208;
	b=flhq5B82XMsxXTaHdTkRmg9XDNaVtuB3t9G36Ex9P+mFmsgJVAMC4ZJwJKjbrx6IEvPx
	 0gUWJTV5TWUDVD/O2M9qXsNsJ0eq+gIl7oger0eIXmdgNQGfALw/avV28bXXN/0S2O8Rg
	 5P5tK0u9nHuQEZngFdSr3BedsE1JAnvNqMT61Ulqdi8gu7BmcbTlSmlLv2Aukczt69zS9
	 PwCRYsf/VsWfHOoVKaZzeSE2RlE0AVRRBhWSHblOyzOICgXFALRIlKM3fBuIcADgYp+Qa
	 aprJCVaqoa48ObwF5c6q/Fn5uvXfK55O4wvjdMEmDIxiNwwAodxZvkx3E7IeiASYuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
	b=EKH+bm7Pen8Is1iJLJlt+oxltXrzQWW/SIPQwg0lOy7SDfjrLvzZpRrL5VJar9mP4MgI
	 Q81AG1F1EjRL+xTtMj/2PT3TK4V3LtF2v3eLNTjcS08NrheTnYZcENffDJWtncQnnimXI
	 A9DSH6dfGXO/grBAM+z5Rc7dPB0eaq0LroRgrYRJeaeeOtB/BJwgJz3k5gx4KrmkgLN47
	 TjvQ4hsXoZgHi8nAl9hqU/13D8GCLmtwfP4tZZEzJgu+HcFvddXFwb6SzoGRKHn6R3haJ
	 Rk9OTL7GggYOhdS1MDKgJHDSB0LqKYob9rvG0PDxvOxLpFqEuigd2Bcpl8wmSreVGgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2p5eQVx;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42EDA606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 07:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42EDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I2p5eQVx
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38d03109f4cso5043646eec.0
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 23:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798703207; x=1799308007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
        b=I2p5eQVxdKhtiLSkpWeLprm4Y2hDJXomLjGiCBu+FxyuHcn3VutkCg/bsE8uSu/H6n
         YpPw+cbcvvNkMo4jl07zdHHK5v/4xDbKevrpw1lta3sobNFcwIPEdeWDtfBZncCu5LB2
         3puwCBMUivI+ilP7wbBo8cQs6CLIiV61i8V/+VsP1DdxUayyfFVCK1zsXpYpkfTF+rZP
         X7jLX4gv/suGZnVO7d4pIOalWMA4vTRVMWZKrfT6PAUMkdj+xH5MVPIypLzRjAWWOTM7
         Kn9GPucwOyyunfym8MCJPFpeqB4qKv1/9++FoQFQ6WjbCyLJJ4L79muyfaQDJFL6sQv6
         HbEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703207; x=1799308007;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R7WTPoCiczT71NkGfMdDw89ZW0WuEe0VX48vHmsRo8M=;
        b=ok5I5f6qXc2FdSmHCIK/qYbRwCHL7fGgASXMU3FaqMrIHdIHmktp3sitRuoLMTk+Hw
         dIJSxmiy/T8TC1LQEo87DAJx5y5UjWKY52TA8Ojb642SG0fQHKHKhtVaKdvGoElaVUfF
         nwmFuScXGdflVVf2jcP7xsCbFw/l1cvTTBTLP+2tqc4K+qtvDaRhrG0K4r6F3/efr2pM
         +/QlhX4IlZn39ZznOZIHFZUlDQSHktjsdVZ/XCjk253OHx2S+mIhDQ8UZVHu0kw4GpeH
         qPl8sQmBXFDTxOaMJ2OXtkGMkk5t8EPs4f3ijw88izBgIIPSDfRGQoOxRjylljp2m7Qy
         ebjg==
X-Forwarded-Encrypted: i=1; AL+hErEkJxqbOF012Zd7MhERtdYZTcYKSGFh4Z9h1pptmSlRGpEq5gV0ZUZM0Nea/u2orqQYoWEG4Hs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkjSxDYPrtsFDAetF14UP5IPctxgIzYxiEwzxOF4vN2Qx5c9do
	7LbYCygjXEZ4JEzVRdjKackJj6eqK9PKWUPzP7nlqb9wQti2U8LORSY=
X-Gm-Gg: AZFdTZeuok4SH3SPezIPA3vXJNQC7JiqntWasXdjnhSkzhe9td53yNZ3PuiYVR8wv74
	SA4jIKrqaSsECgDJqtm9H8V7krVpo7PMssshSnfMnXQFLHjrD2GXMDTdjnTvw5PTt39a17qT4n3
	/+V7Ig+hOaFJs1AjRhzNs1qcgUjYh07P/stpp3KMWt243wFg7sIDLzu5zRkp/tk+u+0weaZpRBL
	9ppXhmt98aU4kOJEfVn85Sw7M3nSTS4W032BXBEMfSvOh9qVSI3+xSqDiQQROL4mCaobkV0bgwh
	+2Ymd3VBEuXBktPvTgqzHAWQUxeP+TtPIbr9LGF5aCHi1TPDvCguN55VsrRiYW42+iWRYuG8YGm
	ox1tuTndySqgDeQsPUos7jbo75mwfIhP3zZhLYoBfdh5N/hThMwOjtimj/2YG3YAnE9XWJmJFo2
	VcrPRghELkiWnbt4wZiNSgn3mTqRajDy1QcOM586QgOtG7SC5iYZkRpLk2uFHALovqs94ivhF9J
	3LkAP2IOQeCJ71X7ydnK6gg2FtpyNq4EIO7b9mVeRB7SR11zskhZGOgKN2pcq0fbraK2bG7py44
	Nb1tLK7VDWRvOA1r6lEnDqWia2jEqsD6BMvhC/nnX/iesENq0hQFxLO2Z7EK75223iR5KVMiLsz
	cyC1hURM3HxzK55oAuZz3crzmgFGke/lRzA==
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr46252113eec.7.1798703207228;
        Wed, 30 Dec 2026 23:46:47 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm116781709c88.8.2026.12.30.23.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:46:46 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net] netlink: don't let a socket filter trim broadcasts for other listeners
Date: Thu, 31 Dec 2026 16:46:40 +0900
Message-ID: <20261231074640.2739512-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179857346304.2435140.7252194520348017692@kernel.org>
References: <179857346304.2435140.7252194520348017692@kernel.org>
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

> Does every listener need its own clone here, even when nothing can trim
> the skb?

No, the cost can be lower. In v2 tx_filter() runs before the clone, and a
clone that was not trimmed is reused for the next listener after a failed
delivery, so a row of congested listeners needs one clone as before.

The one clone for an unshared skb stays. A filter can be attached between a
check of sk->sk_filter and sk_filter(), so I don't see a safe way to hand out
the original skb. The changelog now mentions the extra clone and that it can
fail.

p->skb2 is still needed for the reuse. The two pre-existing issues are not
part of this patch.

pw-bot: cr
