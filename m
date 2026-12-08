Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765841;
	b=xLCP7X4nqF8Qibq1mfXRX1dlAzuZLOLxjoYZlNyWynhGzrkxUZszQDpIrpD7AOjeU0hF
	 g+lxUpmPzx1TzU4sYkdTtoU2gvajW6b2M4ED7fDYtSprr4oUj5SWIocH8BQnUaHu42GZr
	 xKpCT2AsfulX93SCg6kHjkqch94VfzLcXh2uEiBfc+4Ycx9zglK5Dk0RmwXAgLlbGx7o4
	 ipqcaOAqhrO9zDfsCJN82iTwjm8ggxL9VqJzlpgCbJcUH7f4cDIgrdRV3y87khNl6fbQl
	 ETvmjucT7ElyQhXyhSyBNDk1v7JLyNP71cExuHJ2n0mVDRuNSDD1fx2WTrVJAGmEjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765841;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
	b=VnV2us5csiaaBnuQjS/AM4i5+hGKugL1o+gtnsm6DcmXoApOSpNIiapHi5Iicq3uxfN3
	 2rsuT4sxs94cnAL1F1K+6kWy/kjO1x3vWCSTElQiNOHSdRJGPh5f41d0yMB7/0wQizcdk
	 VudOmfw+07iqVyLhwQP8kW8UqXwZnBu/SISLtO9Lp116dP782FQgiBnK7jCY6WzvAjS8h
	 OjMjpShG//0oTGCf8lnmD3O1zFH/VcLo9XKdgO0/0aQIRCQy16n95Kl7hUi9tCUhGiqGb
	 oETAs5Q0LyA0UfpQal/dW1t+KjB+O6Rb+Bbu7z/TcsdqMgEtr9xjW+9eaypRDqtzMbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B8C606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 21:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B8C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=aEKHdKSC
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-ce170fb9dd4so120894a12.1
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:37:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765841; x=1797370641;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:dkim-signature:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=vyICmg6Qi+hQynXJ0seErvEPmEZTRoRqQMJ9+4KuYQPymT+2nfDVmfgRmFFW79uq3A
         C/y3kt6zZfGmzL/+JeYyuNVYAFQN79EdUXuIcDZkrbfbXeIASbNB9tNt1nQQS5VLKoNN
         gomscAHuMU5HxafyySsU/hIgIdGmlG9eqXCKKI/fDlsEB7W8l9WkPgMd719xzPPYR6Le
         0U1cbXMSR/cU+ISeg7n+8EN/usbXfyXlJ7i3hHE+Ko69+CcNRKqHoklmzqSI48olDpKN
         0uJG0LPPnXcSVXITkXTx28YP6BuJtJPYdtwjnY05WNI8RKZusNDhQaAsorrgj2/kDlql
         0fQg==
X-Gm-Message-State: AB4q+uGZda0DcIVvQ70Z8DiKNUa/k0oN1FxeXHYCJ7z7rEvyKIvWtMak
	+E9fnrANf6ZVv1vITHCuh0GBNzpA7kYTArPChPdqKdS2sFB5zPyfwnG7W8aqs71GAhP9id49oU6
	F04YutEW02I0DSQZU5KP6qdmJLi9PsO+Jmvcc0F7tbfAGuNa6QdyfwZ5CX41yneEg8J1m7QKpTw
	VvLJkg8GGWgaE+0sk7daXf91LVytRqrMkUo+Q6GWHSOSOr82FIv4uOXldVo5OW+2u4aYojbdonL
	Kij9Eofdbi6dRqd
X-Gm-Gg: AZFdTZdllFFK0gYg8zQlJLRCZggV/khVVrVq3frNmWbb1xfFPEcR/RAIKkBgWD6wckQ
	65gklqLbi7vVe6MoHTflus9X8c2w/GE1zJ+1Xoha16gfJKAm/K1vWYABVWOsheJaK4lc0ffhyjD
	ECH+XccTPHOanza+HEveNR2y9K2Lp233JQofNpHKHIVGYaRHI/DVn5Trvpiff/SwBh9O3lZliTY
	vP8m5P81N59nKoe25E57LLfojJokG/qnHlq8tbSc2aBQNXHhfKJtjNszU+rdtlmqsWfBbaeKMSI
	0uMbMNV7jcdxsjlOywSu1rgLmr7uam4qzednScRnsvnqtLngY/pDIeIfkRG0dhijXy1OQEIl7Yk
	/N0zPPeW1RGtBl+SsGHCLBrbOpORl+3ZxZgAX21YJNxaMcUMW+3EWFBu9VzidWePdV9nKEbZ6Wp
	CHlIL88Ai8SBWNXbo7Ra7zLfgJ3pwSL6LK9YD1OPoKZ+g=
X-Received: by 2002:a17:90b:2e0b:b0:3b5:c6b9:7de6 with SMTP id 98e67ed59e1d1-3b86f551291mr1010138a91.51.1796765840596;
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-100.dlp.protect.broadcom.com. [144.49.247.100])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b8731a7b6dsm73371a91.3.2026.12.08.13.37.20
        for <netdev@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:37:20 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b588e4bd7fso418726c88.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 13:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1796765839; x=1797370639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1LuoLXfOeRcrgWwcb0bjjQxxfBREyOtSCJUCeRM51rw=;
        b=aEKHdKSCnntIFGTpG5Vam94B57fPBgw1No7LdV0N3pXZamMjb+hytYeGKtmwvAvYh1
         RYO4DE1z/lrqCKLEJbpmLZEvyuShPlohDKHIgoe1kPo0UciTZdD11R8jfYmpr3Dak2qn
         Zju1+V1REgP8Yr7Cu4+IE5a4borq7PaArw3Bw=
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308605c88.40.1796765838962;
        Tue, 08 Dec 2026 13:37:18 -0800 (PST)
X-Received: by 2002:a05:701a:c9cc:10b0:1b5:d170:665b with SMTP id a92af1059eb24-1b5fe88d9aemr308571c88.40.1796765837983;
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6ab090sm1135430c88.13.2026.12.08.13.37.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:37:17 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: netdev@vger.kernel.org
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Hideaki YOSHIFUJI <yoshfuji@linux-ipv6.org>,
	David Ahern <dsahern@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Angus Peng <angus.peng@broadcom.com>,
	Maoyi Xie <maoyi.xie@ntu.edu.sg>,
	linux-kernel@vger.kernel.org (open list),
	linux-kselftest@vger.kernel.org (open list:KERNEL SELFTEST FRAMEWORK),
	bcm-kernel-feedback-list@broadcom.com
Subject: [PATCH net-next v2 0/2] net: ipv6: add strict RFC 4861 6.3.6 default router selection
Date: Tue,  8 Dec 2026 13:36:58 -0800
Message-ID: <cover.1796431651.git.florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

This patch series adds support for strict RFC 4861 section 6.3.6 default
router selection along with a self test to exercise the newly added
sysctl knob.

Changes in v2:

- Patch 1: rework the commit message, the code comment and
  ip-sysctl.rst. The mode is now described as RFC 4861 host behaviour
  with the RFC 4191 "assume reachable" rule turned off, and value 0 is
  described directly instead of as "upstream behaviour"
- Patch 1: document the scope (every route with a gateway, gateway-less
  routes are not ranked), that INCOMPLETE ranks below VALID, that
  router preference only breaks ties, and that ECMP siblings are
  selected by flow hash without ranking or preference
- Patch 1: document that probing is suppressed in strict mode, so a
  failed router is used again only after an RA with a SLLA option or
  an NS from it
- Patch 1: sample the sysctl once in ip6_pol_route() and pass it down
  as RT6_LOOKUP_F_STRICT_RTR, drop the per-candidate dev_net() lookups
  and the early return in rt6_probe()
- Patch 2: the test was silently skipped in CI because the link-local
  address check could not match; fix it and print the reason when
  setup is skipped
- Patch 2: use nexthop objects so that the two default routes are not
  merged into a single ECMP route, and write the out-of-range value
  through /proc/sys
- Patch 2: add a VALID versus INCOMPLETE check, skip the preference
  and probing tests only when CONFIG_IPV6_ROUTER_PREF is missing, and
  fail rather than skip when the positive control does not see an NS

v1: https://lore.kernel.org/netdev/

Angus Peng (1):
  net: ipv6: add strict RFC 4861 6.3.6 default router selection

Florian Fainelli (1):
  selftests: net: add test for ipv6 strict_router_selection

 Documentation/networking/ip-sysctl.rst        |  46 ++
 include/net/ip6_route.h                       |   2 +
 include/net/netns/ipv6.h                      |   1 +
 net/ipv6/route.c                              | 120 +++-
 tools/testing/selftests/net/Makefile          |   1 +
 .../net/ipv6_strict_router_select.sh          | 551 ++++++++++++++++++
 6 files changed, 718 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/net/ipv6_strict_router_select.sh

-- 
2.56.1

