Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850103;
	b=etxLdumHgFxzxksmcmyt6gV90GNup7bwKE50yclpWYstDp7NLj9qPsKjcIip0P+s6VzB
	 IvvtVePDJU/sDyOC2gJcumuURj/ls8fq1huxD1gf9Y5M5q18l4NFahHmURVUronwoyn3g
	 dRmM8B0GKbta5O+d30qvNRw4aUFzTA7+iBXXnPI7TYn61LK5yC3zne/g+uqLB+qRaqnCv
	 /7uSQ83lbGK2p66WXeBcI2IwKvtweQixYt1qNSiFvGbnur5Q7YT3tgXx51t9NWeb0eDJf
	 VYsQK1C0E8LZH9riFW5rdW8VW8s1Do+XAlgDA5sT0vjP2TFYYRa5Ww9AtD4Zq0nkZig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850103;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EOXCw0Nsx+oriJVPPlEO0oxklY30v82HtHvXmbbjmPY=;
	b=QLHNQPaeJkoB+9X9+xo10IrivONg/Ez/FKVrLwElrwwDyOYApdXS3badlA5tFTT+G/t7
	 3VexXJ1w8s+o8xdS2ceRN9S/esFmuZS7JKj0XA1Pdki+2X8Z9M7DesM4qmiPCjKz0x0BX
	 urLCfV+C+qo0dScj+Xu311Yuu7uURF3mfKZXlQAg3qP6MO61l+sPAniBrVq3RNhazA8bu
	 nn5H0jgdL76T2RUF/iuuirqfimZI+E7UEqslq4dQ58F9yv+nNojeVnk6z/oPnw0yBiMN7
	 6oJ7YL+eI1jzIE3Qo976VdyK3S5d4RgKUAyt9jgowCABPQTupbmARK/rAoWRL/8aCMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.193
Received: from mail-oi2-f1.google.com (mail-oi2-f1.google.com [74.125.231.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83B7C606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 21:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83B7C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oi2-f1.google.com with SMTP id 5614622812f47-539d2baa897so464917b6e.0
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 13:01:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850102; x=1797454902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOXCw0Nsx+oriJVPPlEO0oxklY30v82HtHvXmbbjmPY=;
        b=0qgr2d7KCcfRXBcHRC7kh5UaFW1YAoE/WHD0nXodDMvnxxFyJ52SoyPjlYzrWM0D1w
         PIZPw1rhcArp3RZVbziPoAllah/StuWzfbR/hFViLvtTjEd+GWm0Thbzb3EnUg7gBLk+
         w43c3SyZxh6T2CVGqcG5gFlVJ/ltAi4M8clR4TXM24xzJKijESJyBL7EwXl9nmSFGTAw
         mvb8oxjg0seoWdTUk7qYO5ipnedoR6/jxDzxkyenKKULPauAzPK1mcTXqFPJ/+Ru4b1p
         SNxv5swBBMsmjkjccLC7MT1NqlPsbRt4NXFVAwrng6R50/SYtOYVcPcsWdxVhZtdCdw+
         d7SQ==
X-Forwarded-Encrypted: i=1; AL+hErHhtApPAaHBhhO/ZY3y/XDtJ4W58z/BrYAbIqE2aYM/g8a7VeBPH/2+ng8EwBdNtiPz60iuS6I=@vger.kernel.org
X-Gm-Message-State: APuU4Z++q4C/HxfwJ3WUuEweL1kx++4f50CxVS+syqaGWz4plgolXcZs
	ZHUBfPEk4DKUMbt4vOP1RppXEZeySilQ69kAj5eBMEiYJZxD5Xxvyya0
X-Gm-Gg: AZFdTZdQjxUJOYP8xwM3TUsQpiW7+fW7q+N21sBEahONhKby7W0Vc9TFU82/LqKIc5L
	KBOPV9NP6biZk5G2UP0RO58JArv+BZ7HxSQODcD2HvSXwhYJIZBDMyCz/YQvz+u+aKteG5xVdOU
	NkjcJjtA7wBIm82uT0rw3jxyxotscjCj7Lfdf/wgXEb6MbcU2u8XGVb9akGCrsswS/BRKL+7Thf
	Y/d3JbwnNPJGf5qwR1HvuzPGinyj/5PyKujHpRxtid01IPZJhu3/0DwlwPu36LD2+IbtMfaf10M
	4gNl/g0XSN3s9F+z8TZ/4l1MyfS5t1ZXJe+3LBOGd/VUlw0Cg+erlxTwuGL++lYWpmMWSh1cO2P
	+DhKT0wXK+BHmItHaE3jvPjCKk9eQBDp68UlkO1FVrj6DesBgxL20DaOnLy3cnLaRpBeexZh5fk
	bBqGPmMwH8gI+ZRYYsMd8UVCplvzjFxIFCRzcmYLq8JljinelqxNgYMrJGLNP/x2cTKbfJR7j6O
	HtrhdPZ0R79sgJAH0x+8HTXKEUz6T398OK0096qCzahNgUPeqxuaYMKogDH305nAuYUA9E+LCDW
	k0PnNzzORCzXkCO8KpwN/0dNYg==
X-Received: by 2002:a05:6808:4fca:b0:57f:56ad:54ba with SMTP id 5614622812f47-57f93d9c0f9mr4226147b6e.25.1796850102349;
        Wed, 09 Dec 2026 13:01:42 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:86c7:5ac1:64f7:f6e9])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542c6sm2381957b6e.10.2026.12.09.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:01:41 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: netdev-bot+sashiko@kernel.org
Cc: olteanv@gmail.com,
	andrew@lunn.ch,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: sja1105: Limit the bridge ageing time to the MAXAGE range
Date: Wed,  9 Dec 2026 15:01:40 -0600
Message-ID: <20261209210140.1618888-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682159107.3148.17789623330508537543@kernel.org>
References: <179682159107.3148.17789623330508537543@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 09 Dec 2026 13:06:31 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The new limit `ds->ageing_time_max = 0x7fff * 10` in
>   sja1105_setup() can be bypassed.

[...]

> The wraparound itself is in net/dsa/port.c and predates this patch. Still,
> the guarantee this patch claims depends on it. Could the clock_t to ms
> conversion in dsa_port_ageing_time() be done in u64, returning -ERANGE
> when the result exceeds UINT_MAX, before the min/max comparison? Or
> should the commit message be adjusted to describe what the limit
> actually covers?

This is right. dsa_port_ageing_time() stores the result of
jiffies_to_msecs() in an unsigned int, so an ageing time of 2^32 ms
(about 49.7 days) or more wraps before dsa_switch_ageing_time()
compares it with ageing_time_max.

That happens in the DSA core for every driver that sets an ageing time
limit, not only sja1105, so I think it should be fixed there in a
separate patch. With this patch, sja1105 rejects the values between
327.67 s and 2^32 ms, which today are truncated with a WARN.

I will send a v2 with a commit message that says what the limit covers.

pw-bot: cr

Weidong
