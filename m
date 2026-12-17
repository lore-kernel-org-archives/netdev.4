Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521085;
	b=UfiWZ/QWNizrjaaO15e5W0iKP84tMPSCfb9NyyacOrW6SiMRgXvgsZmqwmxq6SccwzYO
	 aZFzByuwcheY2J/g/UbbMV1NLXx34FD/ZA8Bw9nNwrjXZHS2jSxZ2PqshYXww2WVHy11q
	 n1CsPZiNSqEW6yHLImQqcbWt+Ei1mGTufza6Mkr/nz+HRTjIjZG1vDD5ti/ycPMfNJDqk
	 iUTjxOfC3bIqEMwvkZ+yjsLtPbl9sGfGHNB9XYjBu1xEF1j+POzguveXkwp25aPV3LiWV
	 DVYgfOLwwt5HPAQemzWorBcFaXx6IY86xeZF7zpH3TC3PewziXMxyRUvpTSsuggSUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
	b=BUB1utreYr1mvXmj1/FHQm6RAHxVqTnM2TbCNuY3j6SLuxNu/j62wmlKfJxo3uiY9Jk7
	 p5rW8YA19bCQvbLms6l3Lx7VX9J60Hwz0KKnobP50g4Lai38ZjUJIEkGsISjJDmva0Hws
	 TnqQjoVerGM9L1CcRnCIhdOIkob5xNYT+luY02U2EJ3cbKLSWo7crw8oUfvlCFWoJmFcA
	 rjEyw0FJJJvMixeBPfe/asShYQVb4ZabjX8uNOxfi3sBMsB3cW+/TuUCgSjCL37lBS3GO
	 r505TLpXU8qrD09LkQxqVgYAm1CBZ6Pzjz3p+h8rVWpBm82ZTR/pHFp1alwVLv2388Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X3+uUM/s";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 586A1606A329
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 15:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 586A1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3+uUM/s
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so9094075e9.0
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 07:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521084; x=1798125884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
        b=X3+uUM/s1ZLBFzQNgxWT9q+YCKf+pfOoG5D/C2FTDHIRM/BfXw3HtxVzQUU3m4l0wI
         kNOXKycelLHxQo9VGDVOmp1tM0l7pIIUoUdOZX9jZI01ACvumecTJL+DN/TGqo1s4ed5
         cQfBCOlwGaoE1l9Vj4WJ89Q8rzP9J2PNRWB03Im5SWUPm3BdqiGMPs4aSkCGK8cM2xy1
         ufmxcctihNzQ6zQdXIIOPujekuzACgXBRz32alhMQSJHdn7YgWPLcDfjN/p/pQuqaTsy
         rEVVlk0utDYn6b2sK8jwRCWzXc63i45E60P1kXrQz+WUaCzLtSiV3lOT2TVNwWg0eSVX
         5khw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521084; x=1798125884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R4qnsa3wDZ/J/RebYHinHgrw8TLVL5iyK/l8EHVkVPc=;
        b=pjrmUEXng7MBWourDwCQOKo/x/IFIBrTIWK/gC99OKb+YQvyJeuWv6RcgZRUFLrRAS
         zrep1pL4iGm28WEpmazPszdOPPaHDAGKYTVjbg2eWKVWPSPmHIapcxN1CDe6Cnttq6z3
         +/iItvRPycbD5aKB5ePYSll5RUh9htIUJMNkrZWdftvIq2/2URsnPR8CiV0FSzLntYXL
         /Amdf5H+8EGmH29zB9tgjUJr0bfs+arTLldk0gSItQZTWohX/af0aTR72+DK8MSkLwzI
         PM09ZwDheZsIcERqYdqBaJBAiffkG9heSINbIpZqmnq/lUBPvgrMVyJz0Sqbq9NUbZDh
         GMew==
X-Forwarded-Encrypted: i=1; AL+hErEf5LQBxcfVWBsz+E9egtWiUPXzqYsAJFefL3SNohAUc3M+K/Gy+F6yEMkgdBXfQkc9H1qg6mk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8lY9Ulw5jnDmPl+jXSuSJX4AXng5ug4FT4vI9YF5fYTPZYW3e
	1dmU5M+cZhxf6rsPbe0T1Uk1sAbubxEKFjUZCDlLmy+HHh9vIpjOotM=
X-Gm-Gg: AZFdTZf6QDHrFWR/JFGV1NXmMkEUMJZpLNMf61+eBjqQJBC1TaRMr+hgVGYO5LZVy5O
	FYILRxNuTR2Y9jCdL3Y73AUVAs0JVcmut8wrRJiHHGgK3hLc+xTvK0IRNoHKoUz9ToLx3pD3RD4
	O+PPr0Dn/o+4nicFGuobqDBJ9FMRUp5djPW2eG2X1sN7mSjU6c2ZSQ67yBh8ZoI5yq2yTNDcNbL
	eQs1jhNXvCGd4OyNnDQig1FD3ZbKvb4zigDpnCpV3jCQXboGTnSnatBMPGipdLZwAM5j0+EhpdE
	vqOcK2MNAEob8VBuKyUeHVRJoLAPkuGe1OFt/qOu+I4bPpRwuyvVQssKDJ8Uk5AAqQChFSP3Egu
	PVtggZZ75Zsqxz+bCCRH4GI5hQt67rrxfRa54XkGuQcd1vZzFUuIwNs6qXdW9VeA+hOwiQt6lao
	6ojxu96MTc5IFys56Te5/I8nGML+PayIZ8iCT55HC4k46xj+LA1/FCl0vfU6pgIYAZSq6hKA79a
	rYYfRUui66CzYWXKM47Ki7o44d/OIKJqlCRkj0O/BJ+c07GkHaIV7NCvJlCYCDY2jjE1xG0deC0
	hCVGrSnaSdDaU3s6UPKZkFTqk1hL1H6dMkk0
X-Received: by 2002:a05:600c:198c:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd9e0dabdcmr42699235e9.29.1797521083587;
        Thu, 17 Dec 2026 07:24:43 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eade3d8b76sm11209791f8f.2.2026.12.17.07.24.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:24:43 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	maheshb@google.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Date: Thu, 17 Dec 2026 15:24:34 +0000
Message-ID: <20261217152434.3619277-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

On 32-bit x86, THREAD_SIZE is 8K and VMAP_STACK is not supported.
Virtual network devices (ipvlan, macvlan, bonding) combined with packet
forwarding configurations such as IPVS NAT create a legitimate xmit
recursion loop:

  __dev_queue_xmit -> dev_hard_start_xmit -> ipvlan_start_xmit
  -> ipvlan_queue_xmit -> ipvlan_process_outbound -> ip_local_out
  -> nf_hook (IPVS) -> ip_vs_in_hook -> ip_vs_nat_xmit -> ip_output
  -> ip_finish_output2 -> neigh_resolve_output -> __dev_queue_xmit

Each recursion level consumes ~1.4K of stack across the 17-function
xmit path.  XMIT_RECURSION_LIMIT is 8, so the check fires after 9
entries: 9 * 1.4K + ~2K initial chain = 14.6K, far exceeding the 8K
thread stack.  Without VMAP_STACK there is no guard page, so the
overflow silently corrupts adjacent memory.

An unprivileged user can trigger this from a user namespace with
CAP_NET_ADMIN by creating an ipvlan L3 device, adding an IPVS NAT
service, and sending a packet into the resulting routing loop.

Reduce XMIT_RECURSION_LIMIT to 4 when THREAD_SIZE is 8K or less.

Fixes: 2ad7bf363841 ("ipvlan: Initial check-in of the IPVLAN driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 include/linux/netdevice.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/netdevice.h b/include/linux/netdevice.h
index 6c0c38d8884a4..a2a9722a1a583 100644
--- a/include/linux/netdevice.h
+++ b/include/linux/netdevice.h
@@ -3693,7 +3693,7 @@ struct page_pool_bh {
 };
 DECLARE_PER_CPU(struct page_pool_bh, system_page_pool);
 
-#ifdef CONFIG_KASAN
+#if defined(CONFIG_KASAN) || THREAD_SIZE <= 8192
 #define XMIT_RECURSION_LIMIT	4
 #else
 #define XMIT_RECURSION_LIMIT	8
-- 
2.47.3

