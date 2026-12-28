Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443945;
	b=mV0Z+eTHWp092LF0SqbS//nFNP1QP1KNDXWtEJnAe1kwUWMrF3W+aaVbHgwDs2UbKFf+
	 fWmq+yuWQZWvQDTyhRWPix6azKyRNg4QbnusaaBhEp52e9iRJUe1qFH1e6vYNlNx7DFwL
	 K8pxg4cHXk+pE9lsyXyBRpiOJ/XdJKYsRQ5D7EdG2eNIe2D3qCiW4mjULQ4vj6KVK+jS3
	 sU1eXECldoHyWg9TLfimjRykudJ1VE0izXypLolqw+Ie9W+ROpHBuyiLhBasrnZDFsV2G
	 PgwAOPnpnO/4Q7K8MEZjdthCRH/nhH/2+QIeU1T+b2pySgLVIw//86xfLF/S5Q80maA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
	b=BwXSf/8If9PwsLlNkWDmk3b0j7zur/yEGgycGs+YUKdB9thzZtAyk78wuTYLtAqFT9sT
	 BFnzOIfrvGwgBPlPzdpehxqqYwl428tYbZY8hz3pMtob4GxXHQ+vrZRmW4GjYcJTyO2+v
	 Aq2LJH4rvXehQ9K6y0UlCgKsxFw04B/ebWr4Gdw6xCLdFxicmxJRdQ/wUmDrrrDO/Ehp1
	 89c6CvmMrfTeCQUEAuFwGWFDm2RK5V86v//MNQ3CQofaaQd+XBvVIDxQnKMKRJXSFzkoI
	 w6xPXyls1Abt13NsySCXXSe3EMeJBhMdI4aPAyYrvU0tEwWaF8iJMbrlD16GufxQ3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB27606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 07:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB27606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=sknnfXNw
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so1787581a91.1
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 23:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798443944; x=1799048744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=sknnfXNwp/t5fNEeuBBHmViMR74cOMDw+T6P9w5rDkSoZRzrZhllWSmalxRn8enOqG
         ZdgrKQLITbqfT0xP4VVtZalpdPHVfJYnDfkN5Q0HOS308x7OhsdTuGF8nNFd+Jo7gT4s
         vZjDeJ102f9j5BGXU5mnUsjNxR80ynW+G/s+Nc4P00QWfqh1htemoVh1AA9hn6ImUZ7F
         LhSJ5JwLZoLcKuaJLHyQY+aL7AESL9Uc1p9CCh4oUeuA4Sr1AwEYe4iLnWo8sQlzJG0g
         OTVKFuwlbBzUlyGACTYkLvZZcqPS5Ijz+CGekmD6h3TdPPQVipYmb32NUdwTRMoA7kPP
         c8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443944; x=1799048744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0MA2ZZhvcuNwttyIArknkzSd2yGC7hy4lK9/Xz0EsQg=;
        b=pLZ9f564KgwNvUAj7vKB9tZ6LFLYHeL/DsN6BpjSp7qdC/Bwzi84jWmmhaHx2kjvkO
         Gd9ABqhBu2YhpqKx1WxAJtWNlwmmHLNmWoo1IB46d0IP+SCPlZT64qQ8m4vY5d392z9t
         VCql55nqApjK2wFGtrzBZ8QVx+kZXm56rbaNQGnc1DNmNnNHkE+CXy9fxG1VemARsEam
         i1tr0M3l0PpSI3zraLlSpW4HgmNLVNepRzxsJIICM4m/eliKy6Mnw8vItOeHP2on6AmW
         O98Z1JFWzt+j4Q66ltddqu7C5aJ5VKi2crWlMoxzoOyHYHhit359VUxTGhRsklAvRtIC
         i76g==
X-Forwarded-Encrypted: i=1; AL+hErHZkjFFFTLolusfbjV3VYkIoz0SmKmCehNfY6tS4W9BtP44dJbLtik0Oz0GkyGco/buK2EtmvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHv5gFn2JtMn/i+eLdiRb/Hny+4GY390Hu58JGru7hIft0GE4iw
	PdemNyIDtf37tUbzV16F9TsJhPqdX/UAdIQkUJcPDdcuf7F8XfSPJzfFkYL0a09yW0Au
X-Gm-Gg: AZFdTZcNmCi+mpV2YioMExUbf39vrHvOJAYaQhJcckb6oWSEUVTxO/603t6X1dFrvg3
	/u33yXUlokSOf6VtZI7+79zd2AbHTwPpW6Re5sta7gxPKU5Aquisu/eJ9F1P85fhw9aAbLyROAx
	8O06XevM4PJI83Fdsea+9dOh4CDrFKBfFf76rfLbTyHoo1J5Z2xZr2PIiZhhX5lLbew8gja8anO
	hVmw3w1pZiVTYaa+LgSu42kpRbZhcw/OSO4+LqOabvnTibaFMgscAIx/8AgsTya8IewPZMk/yWq
	+7e2HLYJQfhqg8Nia9CJqUfvGhR9Z6OX7AWgGBrDVe5U6ojAKXaVy82wep5G0lIKfm2CDRmwVGU
	HAWy6O39DJ/uAcBg/8BuQmXhyjCRM/l/2UmpT2fu/2r8eNZ3dNkJ2RiSuzLk8y66L16VQw2udU5
	9qEpW8IJJlA62Rpl9jDZkjmtEk7r+zGU+6V3TSvGhYCNba6dOacw+HjxJxj0cn+fQWE/yiH5et1
	ZookbfdGbojsD0bnR7JGiD43jD7pykK7oJyuXT2wEGrcn5E6VyzcRS4u30lseir4sDFB/Rgl3sM
	59wouZzpP39NKj+T+9ShSd4IPzsozN5eDhW7sjZW/pTXgLU=
X-Received: by 2002:a17:90a:e642:b0:3bb:eabd:ec8d with SMTP id 98e67ed59e1d1-3bbeabdfc4emr7373241a91.40.1798443944407;
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462530e6sm19848622b3a.26.2026.12.27.23.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:45:44 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v7] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Mon, 28 Dec 2026 07:45:37 +0000
Message-ID: <20261228074537.3194725-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179838587471.179043.1913617289223448032@kernel.org>
References: <20261223152349.2630576-1-piyus@presceralabs.ai> <179838587471.179043.1913617289223448032@kernel.org>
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

On Sun, Dec 27, 2026 at 03:37:54PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this queue_work() in rds_ib_conn_path_shutdown() (net/rds/ib_cm.c) lead to
> a NULL pointer dereference when the send CQ was never created?

Yes.  With a debug delay after the increment and a first connection to an
address that does not answer, v7 crashes in poll_scq().  v8 queues the
work only if there is a send CQ.

> Would reading ibmr->ic before the cmpxchg(), or passing in the ic that the CQE
> handler already has, avoid this?

Yes, v8 reads it before.  With that window widened, v7 ended with one
connection's count at 1 and the other's at -1, and neither came back.
The same test does not do this on v8.

> Would it make sense to also check cp_state before the atomic_inc(), and
> fail with -ENODEV without touching the count if the path is not up?

Yes, v8 does that and keeps the check after the barrier.  With eight tasks
retrying and a 100 ms debug delay after the increment, the shutdown waited
21 seconds on v7, until the tasks were killed, and 90 ms on v8.

> Should this loop retry the QP transition, or at
> least warn or have a way out?

Not in this patch.  The stuck REG_MR also keeps its i_fastreg_wrs slot, so
without this patch the ring wait below never ends either in that case.
And leaving the wait early would free the QP while the request may still
be using it.  This is from reading the code; I have not tested it.

The other points are older than this patch and v8 does not change them.
The use of the MR in rds_ib_mr_cqe_handler() after the state change, and
the map that succeeds after a flushed REG_MR, need their own fixes, as I
said for v6.  The ring wait that does not end while an MR is held also
shows up in our stress runs, with and without this patch.  I have not
looked into the stale MR unmap order or the ODP device reference yet.

v8: https://lore.kernel.org/all/20261228074504.3189928-1-piyus@presceralabs.ai/

pw-bot: cr
