Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797572192;
	b=QJvB7XCum+blj7f2gvE9y7LtgjYAoCFSWnUz0xYNEU4s1fHOh/Ks3TmfstHJJ9xenrDv
	 JCvtVMy58Y1uBS2zbfds04WeLj9Ro7t7AK+L+Z6gU9+7fJZ7yPbPZpxF3vm7ASVd3bIPH
	 LnHq7MQ/TUeA6LWnSx787HDU2HuAdhxlctKdscmc1uJ60dKQMWHDdMOKYK1jRW8wH35D2
	 QO1/ryAi0BDmUpAWYjPKxYZVw521kTvmwfZWOi+/LHF5mO7d6NaRfh6jesj7h3xWOJCAj
	 sIUcGR0Cju9nqyy//fGZkfMyZKxp2jpGA02xJaHJudsgEPTib9oRtSKk4//aHDKlRkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797572192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0kEwrg1VsExZstHto8pUonP2aWdRnzeZsEBP7a4qfu8=;
	b=Cp/Z98sOS1r3eZOfXiy0xVSKkMbGKBvG+QGalfJY/4T5R0iade+lckFowio25HpYtzM1
	 f3CP03spxeQIyj3chI6t8T39rC6NraD8t6Z5lBiJNA4RCEt3tZSmA3rnY+n6nHlmSLxEQ
	 8RYdj/jwzgg2huhXjMMpgJAnum8dXRy0g7jsOpdU4Df2RTx1CqGCp05+76Z3qzl72/AXy
	 W/VXhaEy7l3XYecAVu7YP+9paviQgyFeKKp0c//xXrZL1fqWiJxV41/JdeOB3cVCAvV2J
	 V9evnaKa0h+IetF1Y0VKWemmwrAR9hStQxs4HForlgi0LT6X/HNM4cWyQ1XiXPfxN2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMQbf0Ev;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF86606A31D
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMQbf0Ev
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874781f6easo162416eec.3
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 21:36:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572191; x=1798176991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0kEwrg1VsExZstHto8pUonP2aWdRnzeZsEBP7a4qfu8=;
        b=dMQbf0EvhH4uuH5FFlt3r7gX/JyBth5pAQ8o7NnVlOIpEPLUpae4xzC9JqlDWqojh7
         dME0GQKculCQdp9PFhr5YvlELWpwpHxpC95j78WlWPbqsBvrGP4rcc9O48svnvED6yFJ
         R0lv6IszRWMmFLfBAqDF0DorxoTTC08UNltwxHFMtfxfIxI0vUBdKzzC2keC7cGmm8Vq
         SCSyydn8r2Gi+ljisMhmQ+bPkNmMKVEA2k9qYei3zVdI5JMWq/Wumc7L//IUn1PqBn/l
         TOTu7Vhr2eVFvXMSyGsDyEi2iNp7Z8JKJOW3thRpX54ZmFBI/jE81jd/GpQfdEQeWHUN
         wgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572191; x=1798176991;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0kEwrg1VsExZstHto8pUonP2aWdRnzeZsEBP7a4qfu8=;
        b=LSmoGx2HaXja6n5eKTFcHDqZv2Cs+5aSXOHIEIQWlfLtN//EwMlxK63KIpZuqdNEH7
         nY7Xrq/5hRDPi97Bk0vFWHO1iiOb2KNZijAjDBxqixTZL/yo+JUdRwE9sTZOnwRRfoV9
         N3uzfT2DkqN0nkZH7c1XFvmmZ2BKUWCCf/KfMliUUgGZ+T/jAErRTG6cQhvFrRoiyuLX
         Mh3O2Nlt1dvIXvEhexmXaul7wVB7PMwTHqkHdeyxEkYGolfmVpcOSmiJGDMEmHbqB46X
         5yPXxH4DkC1DH8qm/DuhDN1NnEimL5RsKCw2YPTncbgQ3cq2wFRjyrwbW6AguCfpS9ii
         uFFQ==
X-Forwarded-Encrypted: i=1; AL+hErHVvThUXgIsXfBrrsb14nVc4XHx5p0ZK/wzruD/UBlXmbcKiv7ZV7NL/+agizqbC7Z5jnGvfR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQuf0oeYTni8jFBnNNcf/gJRuHDfba5K2moDp0OquRsZMWQLU8
	jVccrz8aWTmik4oz9bzrsDPUQNZVHD5fUUa0szxB+rYvXF5G3iyzdTcI
X-Gm-Gg: AZFdTZcCtjO2G5jYSOjqi81ptdPeJKhZ7DfhUdYdCBKkKCgcNGjPV0KGuc+sWcjF3BM
	+mQhLpYLxK768achbEU3gz0PY3ddNcISk3cRH/zQ0m7e2kBcfWzgmPN7NZtmzM5KSrrS4nqx2CN
	LRVkBIIilIYZs+WukRBUWcCBTACfnjFeM4a6ooCN06aHMZ0o4ucN5Qo5KUM0S3hC0/fVSl3fK3q
	rVgwHV33ar2U+3iCtdv9rGkKpZbMJlbN16zY2NlkUCWeCZWUGlfkAOahAaOJ8Ag9RaBnM/4OYL4
	QjUK32TXvKpKQG/Ua7rDzAHHwb6DCe3vPeujwRfYnV6k6NCQzplz8eLwNatz4xbhwP0GQVEDBhG
	zSjkwM7/GOONMiSwln8ovbK1yCl7Jcdz9JotqgR8iLgZyZ6+cpUIHy3kouaZmq0WmFG2rYP36Ld
	rjLha6C8dvYML0ruJvDlEGKPXTcFwpbpKMUeF6OSE5a4ZwoshsvPgvo+eifSFgVQzD8RmpQRXK3
	rGkn3BTfR4/xdAJrYz0GPzMeAZCmNJ/YufTDHcnvhGGMY7brUvCl3WFKrGP9oXyCLVNqf6OML6A
	ZrxWxHR6DfXX+4VKqVql7gqzJLR0nA2I91BBQsOWnOpYEFCMnsDchYsQvfJUVq6mc3lLMyHdYHi
	GZjtbdd8Y2oNUhtXMAGIxYtZQtROkmAaVubQPh+O8MCMBjVK23Wpjshz2
X-Received: by 2002:a05:693c:a79c:20b0:38a:43c0:9a5a with SMTP id 5a478bee46e88-38a725afd9emr4779714eec.2.1797572190699;
        Thu, 17 Dec 2026 21:36:30 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm13774523eec.23.2026.12.17.21.36.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:36:30 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: Jiri Pirko <jiri@resnulli.us>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Paul Blakey <paulb@mellanox.com>,
	Yossi Kuperman <yossiku@mellanox.com>,
	Ilya Maximets <i.maximets@ovn.org>,
	Zero Day Initiative <zdi-disclosures@trendmicro.com>,
	Aaron Conole <aconole@redhat.com>,
	Eelco Chaudron <echaudro@redhat.com>
Subject: Re: [PATCH net] net/sched: act_ct: restore tc_at_ingress after defragmentation
Date: Fri, 18 Dec 2026 14:36:12 +0900
Message-ID: <20261218053613.140530-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <CAM0EoMk56vKWNOSDHGC9hnmbEwpiBHDRS8u28tWCF7G5uUVeRA@mail.gmail.com>
References: <CAM0EoMk56vKWNOSDHGC9hnmbEwpiBHDRS8u28tWCF7G5uUVeRA@mail.gmail.com>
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

Hi Jamal,

Thanks for the patches. I tested them in QEMU on KASAN kernels. On
their own they don't stop the use-after-free from my reproducer: the
act_ct one recomputes nh_ofs but leaves tc_at_ingress as the first
fragment had it, so the v1 change is still needed. With v1 and both of
your patches applied, my reproducer and the cases your patches target
all come out clean, and tc-testing's ct tests pass.

So I'd like to send a 3-patch series: v1, then your act_ct patch, then
your OVS patch. I made one change to the act_ct patch: it recomputes
the offset only when act_ct pulled a link-layer header, and drops the
packet when the reassembled skb has none. Otherwise an Ethernet first
fragment that completes on a tun device's egress goes out with its
Ethernet header in front of the IP header. The OVS patch only gained a
skb_mac_header_was_set() check like the act_ct one.

Since most of the code in 2 and 3 is yours, I'd put Co-developed-by and
your Signed-off-by on both. Is that OK with you? I won't send the
series before you say so. And should the OVS patch carry a
Suggested-by for Ilya?

Thanks,
Sanghyun
