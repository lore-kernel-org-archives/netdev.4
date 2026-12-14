Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271947;
	b=i7i70qc5KO7gjw8neXDiaVzcsUu8g1sU46u2+PyJN7ntQOk4gDk0bRaUFaUgFbsh5yyC
	 ZdCLYgJJqem9gKhxtwvdTD6QwwZK53eYtkb8zy0BarueLdw4tlKZil55p0CDOuXwWhDaA
	 BAoYRb0LKQ/ye0FoTA4w1t+f6nR4FfffwbW4bbbcDm+G9hcZb+mLvwJScQwJlk30S85Hx
	 3Ooyya5pIn8z1z1qt/OSQpvdrT/EgO21jsqo1Cd+7FBIv1G71zRyA9/ixmc2159zFVWbd
	 z5RRUIYuXskdEgjw1TnPaRFcZKdjrNsKl9iYznbxFNy0gAwdsvZIayZ9X/YrDA8WYuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
	b=hc7NSXs+/fngSI36a5FSRxe9j0D3WbOxdFSmwG6MtFFWo478/MJ0UNREkJFr+PCQsKdv
	 XLQgN96QUrzI6Z3yUSi3UdR31HuhXjh82/IZeEhBI4mEClim7WI5uNA3wGClwWSXqo/Fl
	 tPbSxKKCPwTnhqLiwwJ17rRHDo487WkDmPA6QXScsk++MsfKqJ/NS4YeK9kXqgEX1GVj0
	 JFIJVd0UyS6d/cTS6cFZpkFRJvpv1KsCqakjRjhNC16vyHqEOns1iN9RwrU1u0Vwx7p7l
	 f5sVPH3vcBGZwJm6E7Hvb7Re/QR/YNjj9DFczwHCav6IdzQ6RFPPBNayKytXZvUmJwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="p5nu6c/s";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13136606A321
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 18:12:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13136606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=p5nu6c/s
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5803382c147so488506b6e.1
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 10:12:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271946; x=1797876746; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=p5nu6c/s7bfl/3yWnAFdMT0YkdIR5dq4SgvHxGOMJDVGd/6Soyrb241frPI9nSzVYZ
         zFPR0lmJ/sQTQOAWKAPMe0IRYzFh+pGzmiYSV6JEB/knMAdnso17Gsn1UOjXy+e3caDk
         tgXWkd1IeV6UWgBKuvsN6r9OdcJ8EAXOFkTSr+qH8ukR+z7Ym+gUhYY2RHSDotWRFJZp
         2ahVYSH5AYM1/e77bEGcuN1ZzNqnmYe9ADxGu+sRBol9KfhQHVqSqM+lnXGNha79Yct+
         hvkft194f7qnNM76DlX8ijG4QX7NPiuxZRGkI8w9+dWdGGYlz7LS7qsWauFiUzahzP7X
         J0/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271946; x=1797876746;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lNjGRwa+oByClRjXNx6qG/ylgJcdqt2AAVz1oAHcJEs=;
        b=pRKL78bEw7l3ylQXmK8vNBXv4wdYTvH5PLLosr/TBG6fkQlH0IwIP2/E6rr6wXoTKD
         0jchbQb6zMFlnwudgDBscn93OrBQyAzGPmxMnROXLT8h3hozEtV+v1Gzkmf0SHlvQL3i
         b8BHeQ8onAkFtM0xee8+EUxJIuBKZRdES5Osh3Se8dvxnx4GUspxtN1tb11EtJgQ0Zy/
         xA7nbqKf962dkcUNyFGDymKgwmzD1xeiwx2CaokgfdkJHblibDRlBTZGXU93L495S82C
         GRz5ZNDoeSkd5J/RBdavFSPX9pDTtcX9/LTLIc6TaajRzeXLCVB3IyE0GSpqNc/khHHs
         iZuQ==
X-Forwarded-Encrypted: i=1; AL+hErHAW1cMpVxhNDi9y0RWo5HXSaifRGz8FlpZEfSnEOkRi7CVVnIBgYb9NH2jzV1/KQxK9wzGKkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LKXSDIHmxv6PJM1ZQh4qmq6UEO59VTQNo+v+iqM/F1FkOuyxH
	nIWnMmKk3uya3mjB0SJhWCMxusCkWCC0P6B5WFm1+i2i9ZMPfL+wAcg1IXeTHlOssElFqdLZMxb
	+8mGGI+L6Vg==
X-Received: from oaus7-n1.prod.google.com ([2002:a05:6870:4347:10b0:44a:e407:f031])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:15a9:b0:4f4:6421:5efe
 with SMTP id 5614622812f47-57fedcc2bc3mr8320071b6e.36.1797271945625; Mon, 14
 Dec 2026 10:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:19 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181219.525367-1-irogers@google.com>
Subject: [PATCH iwl-net] ice: fix stack-use-after-scope of temp in ice_sched_add_nodes_to_layer()
From: Ian Rogers <irogers@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: llvm@lists.linux.dev, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ice_sched_add_nodes_to_layer(), `u32 temp` is declared inside the
`while (*num_nodes_added < num_nodes)` loop body, but its address is
stored in the outer-scope `first_teid_ptr` when advancing to a sibling
parent node:

    if (num_added)
        first_teid_ptr = &temp;

At the end of the loop iteration, `temp`'s lifetime ends, so on the
next iteration ice_sched_add_nodes_to_hw_layer() ->
ice_sched_add_elems() writes through `first_teid_ptr` to an out-of-scope
stack object, which is undefined behavior under C object lifetime rules.

Hoist `u32 temp;` out of the `while` loop so its lifetime covers all
iterations of the loop.

This issue was discovered by Clang's -Wlifetime-safety-use-after-scope
warning on an x86_64 allyesconfig build (audited with AI assistance).
Intel E800 hardware is not available, so it was validated in QEMU
(x86_64 + KASAN/UBSAN, with ice_sched.o built with
-fsanitize-address-use-after-scope) using a temporary KUnit harness
that mocks AQ add/query helpers to exercise the sibling-parent spill
path: disassembly confirmed `temp` was 0xf8-poisoned at loop-body exit
before the patch and stays live across all iterations after the patch,
with multi-parent node addition passing cleanly (no kernel selftests
cover this driver path).

Fixes: 7fb09a737536 ("ice: Modify recursive way of adding nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 drivers/net/ethernet/intel/ice/ice_sched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_sched.c b/drivers/net/ethernet/intel/ice/ice_sched.c
index a5c7a4e1ceba..befca4e49377 100644
--- a/drivers/net/ethernet/intel/ice/ice_sched.c
+++ b/drivers/net/ethernet/intel/ice/ice_sched.c
@@ -1069,11 +1069,11 @@ ice_sched_add_nodes_to_layer(struct ice_port_info *pi,
 	u32 *first_teid_ptr = first_node_teid;
 	u16 new_num_nodes = num_nodes;
 	int status = 0;
+	u32 temp;
 
 	*num_nodes_added = 0;
 	while (*num_nodes_added < num_nodes) {
 		u16 max_child_nodes, num_added = 0;
-		u32 temp;
 
 		status = ice_sched_add_nodes_to_hw_layer(pi, tc_node, parent,
 							 layer,	new_num_nodes,
-- 
2.56.1.987.g2ec0ab4260-goog

