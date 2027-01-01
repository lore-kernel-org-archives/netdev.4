Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806841;
	b=3Fnpz6sroTnqfMhj/Y6IIrrvsdQtQyu7zsn6kR3yweAlLkVb0blqSPJHXPfffMNgVEDf
	 NZ9PV0FctjxwKfo3kD6vp0xtIdOzH2Xdwxe+Myer4BBzTI+Kl8utBNeSqNaIrwvLGyakV
	 E3HI0/iCNfy5FmRr4/VutLLZfGHkGLylLuQ5ETPYxCAXVdbA13JCPTTO7vBLQ7d/LIuj+
	 il8ouO+6pMU6s5lDieRRydT32KaRW5jZFADkpEBINMzinrGWP2/0czxxYBk0x1fwS9IBY
	 m2V9VLqABBNN3po46q5AbHXT2LN6pHuEXn/KQgj55b0z87qIRQp+UIeBd9/4/IxHhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
	b=Rl9S8Pus/TIbNEoNNNbSASofqKZX0wjB9aDIpmcaiAdH1hvLIXftMZ5hNkKvrUTWmbF8
	 qUs4w4vCWSnLpuNonlOfTHl/IZQlvQQ47HCVN2riJUYa0Lw8aeDe9OizQqNIAvls/PJ0S
	 qeDvhhuWPuAm5NURbY+4W70r2qSLZJkkT3ILC+aS9PQFRIRl/AXB+mcDOLuzuuVx3q30M
	 UdliioR/73gZ73E39Kw2hqRqggjKi017OygrV+9u7BRbEmM9SFs7Ub7x1yGp0X2VlyQnv
	 Oygx4Zriwue+3vvT18C95R53g0COv+b1kgRQiUKanQRA9VGW+OJvQRe2uCstWCD+1pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMrZkj2H;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB27E606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 12:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB27E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMrZkj2H
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so5431038a91.3
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 04:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798806840; x=1799411640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
        b=lMrZkj2HBKd6e7W/A08Yf0no9ZoaDM3Muc8gJCs6OrCr2eV35P3f/iFLaCvrSmB3CC
         aKaKOcclRdsJqmy8TaZX5zi+FlIBAtdN/LLWP8HXOdN8lsk8ohnHJjANAurhQ3+WtYW0
         eB2QhJV9r+O17HNio2lam+otzUiLXfDzY+f1VwoWEiEw63/RWtk4jho8KPq+HaJMiPuZ
         QhZ37p10B1PbDrPEfHodf0wLtoY1xLJNd1F6X3eI1ddn9AVrLtVoXtKEpFFCLyiKCGtV
         AROIis1lciWYkruLpHwNKvPQuxU3T3gJJQjZ/J27l/TFyeZ+YcMXfFQLxKCyM/7q0jlZ
         0zoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798806840; x=1799411640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+JyQRDi27aXSrTOkAtJBBxEFck7yp/CM59Njnd89bs=;
        b=FsIoOaEpjyuZUJ51baPjygrOzhvTrVJpOFwUw4uOCKQZHhTg05iMEMOLC1e4McVJ6K
         GfAwK5sl4kb2TmzA/2FMkYhSfZJY25aJHbORJTSeB1KAgLChzc/iMwE9HZwarOJbo8hk
         1WYMzba+6uphHXW1TPXSak5a+ZR+vi100+Yp1qzE+AuMf83QfaZlsrySL956hZVhrD7J
         Kh8s/VaAFsImRnZlSnQ7mP/ld/VB8Ol2PjHT4PDe7pUmHJu5mnAL/nO2DbCIXPyr0Adc
         L4MJzy8Tl+25oD8QWAMHV/oGZrrtSxJnQvXqAUx0nWfpmTa+HZ3CL//ikkCglB1mkb0E
         0yJw==
X-Forwarded-Encrypted: i=1; AL+hErEpHbH2sxcXGp/X3ou+AKie+MpSQoWev9jLDG4VF5ClechK4d5H//8kaujQRP170yqdGCt4zNM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEnUxgiWkmRiYYJqmxhwrjTmzZSe2oR/n2weXoVcLMEqx4gNikM
	WvWj80QGT1Oz8kcV60y6Su/0EQ5VOBQqo8ajPTdrWUJjxKUR5d1jIkrV
X-Gm-Gg: AZFdTZc/kFWi9anifhaBoiIzfURswUoTXpVMT7prugQEXnIlYbIWjE/+xW27wGneKV7
	rsBmMvVc6paPAcCVhxo9jHTmgO+bP7BtTnEJDkJnq0+Ft9h68gtBpU6kqJmiLn9MJrh5uP9W+1I
	fMg1PQczqnGcaeerSC5GiiXN4BqzJ9fbFriBMQvnZJXB6WdIhbxPovm/trrec0v6z0FDq+aOpwA
	reTVN8+UiPQY6Gwu9M9xdZc+5YlEfdYSBTpuMvQ2eREKeIVtFzoM15c+rMLu/xA58YuoMWdz/IN
	kXal5roUL3evVJJaH/eMOoBYBOEH3c2oJUOglY5srY8aoE070CS1zWl7rXRH2WtD6+SYXr3r+8k
	o8YaIJDJcDCXEw1f64I5U2wmoYNHw5/PkQHo4TqyOrSBM4BN4M7Re3psQB31l3sF+sl55f2sjYb
	trEHZ3YPdnnQBhimaWo1U+tbMiJo467OANqSv1FB2eSHNtUF5qgdDF/NgK1RPIngGUMgYmg9G7g
	cMIKNoyEPfbpehkAvZfsNMPPsZ3I1tthnk/nUO8dTZGLJ/9+r0ZJG8NbVnSSkhaBZanJiWKhAW+
	aWX0IURSxFVGPQ0YBcRwOUu0KgYDQ8uVRMfRVDycbhLYi7hiw6oFb1QcZA4TpTd/uQ==
X-Received: by 2002:a17:90b:2f47:b0:3bc:34c:e220 with SMTP id 98e67ed59e1d1-3bc034ce506mr20460178a91.33.1798806839977;
        Fri, 01 Jan 2027 04:33:59 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm31810536a91.0.2027.01.01.04.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:33:59 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev
Subject: Re: [PATCH ipsec] xfrm: iptfs: don't edit shared skb data when aggregating
Date: Fri,  1 Jan 2027 21:33:53 +0900
Message-ID: <20270101123353.985-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261228114711.779-1-sbfmt06@gmail.com>
References: <20261228114711.779-1-sbfmt06@gmail.com>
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

On Mon, Dec 28, 2026 at 08:47:11PM +0900, Minjun Choi wrote:
> xfrm: iptfs: don't edit shared skb data when aggregating

Please ignore this patch. Commit 3a27b953b487 ("xfrm: iptfs: don't modify
skbs it doesn't own when aggregating") by Andrii Tereshchenko already fixes
the same bug in ipsec.git. With it, my reproducers don't trigger any more.

Sorry for the noise. I had only checked mainline and net.git.

Thanks,
Minjun
