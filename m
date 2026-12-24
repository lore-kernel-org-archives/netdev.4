Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116786;
	b=UZpXwCxlCyW/ulbBjgxUl3o5EtlFMowvLXYaqJkvZkFg/viSeQIF/O4jWX401Ji+wf1q
	 QUwg9wdPBf1B7cn1g7xl0uLoTIsVDOoBN62mxLOLKZCGcYaejbsXX4elR1XWCv8Hwwsze
	 VyptUfhl+8WNBQKXk2CjjfZRIFi6eO2MuIjzzAaPF0Q9ZiQZBQqaDl9fMxyVLoxNTfo+g
	 2Va9PA2rARMMeiPnIdG5EnuGHMbRCv8Ha+ACz0KQOtm1Su2tghDy7LXiRQlZtiwH1bPUj
	 YIdI3fN1ZnOsbEBT2lZvz8e40fbJC/sHq7YpX6U2+2i40p1zsn1qof3K14bgKmkJASA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
	b=Ao84v+YJ+MOpeF8GcOxZJ3wb0unCpuf4qmprDGuBtJS5sJtA9MTTOO9pcs8Ns9O/wf4V
	 UUz15zf8ILFoeF7KFQ14p6NmBCKJh1DfdyDOn4lFvZZidHKeVNP4rapOx3FN/3pMAtaWg
	 RqtG4hKYb1JKD/kyVgO2b1REZmCyC2OgF4Wgk9KsHjX5N0l4kY0wSOvKxZoO+44p5Lwoq
	 m6sm1bZSLchc7Szjh3eayBrPYylZ+pJpxZFzvRepGV1tEnAySD2WvKkTTQNrF+jGdiw7h
	 75osCnRVqG6qYkMaPyf+SiH8lCexGwmWz5nTdmq4MBRlbbGsKVE8pJk1GZv+fuIIRLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVAKyIz6;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEAF606A321
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 12:53:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEAF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVAKyIz6
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso1850656b3a.2
        for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 04:53:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798116785; x=1798721585; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
        b=pVAKyIz6IzlCdPXf77ZVIIMovHZW83/CxYKGdXuMXSlNmTnxvxQ9gEEPPspjlGWkZn
         4AZL43Zb7b9MpchzMUlSp6lpZaVqmoecnrFlbTUt1EEeNZ7RquiYreJ3dApCKECUO2fQ
         w7BtDz3Wd852hMQSGhKBsG3VDSEHkbYVo3HeA/FqDz5dRczKx88uBW370dn0uIQ+ocRg
         qpg+whVhAdjKQjmF7m+vuAnjjelNf0kLldady1bFfL/B+0Nt4sVjJ3wz5eL5QBNbYd3D
         CwoNntKjESE2mbjAgC8CfGOsfs7AHB14fH+oy9iWERIyXp1tv2jJBByR3IlkLfebOS8/
         buMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116785; x=1798721585;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VWrGPZmQxzboVMDkK/ifmP9loMf/RGDst/883pLN/+8=;
        b=XeotLBmQwiWMHc4n6qQK93mfeXG3piA2G43y74L9GtDXtj4PNs7+w7RxRZhAVuSmSE
         fjuabHk31ObNhnZ79MrP0whNYTusJYGK/xUrCzsI1EtOS/o1CX767Bf01SBD2Hf0GTp2
         V2/yt5Po+qOv1NkOqBgG0J60Vs3o+p+bw4rvv4Sys3Bapg93p9OqiZumoiKoE/CK0EPF
         V3YQrZF486EBhfw/dAygY+z3TA8WRPP5bU5+QiQ0e8veQKKM/NESSwBFcy8PUnSPWM3M
         UrStn5wWYv7K2OBtUDiU+j4cPWsHgMApHl/oQnGZ0egTuiu9GrMtExnyWM/bVBjP+FZw
         SqoA==
X-Gm-Message-State: AB4q+uFKOdjGseV1g3Md3s0Ts1Ef6Mi5QZbMlRHJFu0Ci1z/2TQKH9nL
	StOnMl05KbKXCM2vh2b0kSeHP6H9niv/Z93nodR4lmilexdhRIUAzFXUstSXtjg=
X-Gm-Gg: AZFdTZeO0tNU9it3Q7GE0+ODoAncEmfmSko0GrnHPhHVaSqrx6zMBqK4+vXZae+6zob
	U24thknO8WpD9j2vWC87ikpUgE+NUEDhYj08agBoYQ31P/eqtNcUfehT+AzoIFYoFGwpnFSYGS6
	5M0Mcw1HceeHfFVi+mszTMdjhZKPMwhzOl7gZlXc0cbMhW4iCrKVID7FmlPnFPLgSKpi43zLkgy
	oxgGKrYWfW/dhdw3XJ9VHhMFQFjlnGW1RzsmPWAS9qrsVYqd4wpAwC5khqzcLibnxxBaK3xY94L
	pzFAucH6gDB+LyYvTrHxVGE+Q9A0jl3LnFJ90HVhKTv0mm82gwl2kSHDG43MqIN2HRnRFee4+Mr
	wCw50KH402O4RntPTu7TkJJCGVVxD6ie3cpG7VNr3fr5i1pxrPFkVivPewfDcWuMKK7QDPeNqHx
	8OT55FaQVDtLJQqWNqJF/QZCtajpXNelfSgMTRbYRHNvElZy2cnkYyRopji1BPDTcP9HAX1kRAY
	a7+7jDrq5UPcp4PrUibgxP8du2kNOUvmtV8XldXPZvrb2iZZNWi8o/9VV7zlaXYcG7SL3XB5kTH
	9MVYtLY1wIKqoe/CPDDEhsi9lNzpZbig1jWJxaItmyhGgqD5lGUSvevdGyavQtvUNGlT72zkKHU
	CX41vJv5npcEl
X-Received: by 2002:a05:6a00:1797:b0:8e0:bb65:6702 with SMTP id d2e1a72fcca58-8f274c08909mr7551739b3a.5.1798116784952;
        Thu, 24 Dec 2026 04:53:04 -0800 (PST)
Received: from MalHyuk.localdomain ([211.201.32.99])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b282sm12823500b3a.11.2026.12.24.04.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:53:04 -0800 (PST)
From: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>
To: netdev@vger.kernel.org,
	Steffen Klassert <steffen.klassert@secunet.com>
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Simon Horman <horms@kernel.org>
Subject: Re: [PATCH] xfrm: interface: make the skb head writable before transforming
Date: Thu, 24 Dec 2026 21:53:00 +0900
Message-ID: <20261224125300.1460537-1-malhyuk97@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224104519.868666-1-malhyuk97@gmail.com>
References: <20261224104519.868666-1-malhyuk97@gmail.com>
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

Please drop this patch. Julius already fixes the problem in
xfrm_skb_check_space(), and I missed that series before posting, sorry:
https://lore.kernel.org/netdev/20261212162501.3576906-2-julius@bairaktaris.de/

With only its xfrm_skb_check_space() change (from v8) applied to 6.12.123, my
xfrm interface and vrf reproducers no longer crash the kernel. Without it both
end in a general protection fault in skb_release_data(), run as uid 1000 in a
new user and network namespace with /dev/net/tun set to 0666.

My changelog and my earlier reply said that KASAN reports an out-of-bounds
write. That was wrong. The write itself is not reported, only the later crash
on the overwritten skb_shared_info.

On how this was found: an LLM-assisted code audit looking for other places
with the ipvlan problem.
