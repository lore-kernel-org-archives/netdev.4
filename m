Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935041;
	b=gl9iWpWAjYZnHnIH1l7xaBEPDtKfdg/liihuEXfsTk0AF7i+dNTgMLtiO3HO21fXUhAA
	 WtYSK9I8f0hrnwVKPCjELAgxMSJ+Ub6dblffJJwwfUM4pYrHfNH0LR5dCbzsemclKwKZ+
	 ihXh/9lZFZveFtFnRFfqSUkrRWjlq6hqvssiH5VEgW8/SGxyebrdiNtRtttOeKHZOD6kQ
	 i3B5O9QvZXFLcgH5Lfk7u6kTrKJF1mlgmhMxxUFrZ5kjkM61cLf0HCzwDoAdfMB0VcGTg
	 DfQ4oxXi0zFSOY7RqWtp7cIIK/oTVXz+wy9Dw7k0dbJ4qFkFG8WZ9HC44KsDdFA6YFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
	b=lgHGSlc/0GtJr2oPWDdaNUeaJDpYuJ4cfYt1r2Wrw5QPq89qtCt84q5p3HVXZa5J3V6Q
	 1qWxUh/9yptYvMBfn7nLXhyJzPMSDzfaGO6S/PzPOoOLm1LCqRKd6cMS5pJQdshVoE2GB
	 w17IdK9qDWxSfho/Gpu2jI3+EAIELBxmj6xBul5dtgFV8yRqAMNq0UCU5eXy6ucSa1oW2
	 WIrAU/C79xLX1dGU2XVP/6ri7zdryCSloxtbX2PkoMDbFcmG9xLNiCCDYqNM6owLr749F
	 AdJjXQwW2TV15NmZjc8bBOZy28LjaQSPRSSUPedXjOsRO7JCDHDpcUURJ75Q9ahsQVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBDTDK+8;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FD4606A680
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87FD4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBDTDK+8
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f037541aefso79158e0c.1
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 12:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935039; x=1797539839; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
        b=XBDTDK+8eyxHAGziMLpout3SgxDosJmmAqWna8ux4q06Ej3xxyVCMyzcyd8KnaDBep
         ViJGaTwkjPn0P1inHMdNC8mu5ltlIz3+aDHPfiJOaSnK6ICfkqGC08pSVjJIRUudIgDj
         tQlzEFy/X8VNTpdPe1pAroLCKJBIh9Fm0Az+ENSjyLtPXIgL2ao0t9Oyf8KWz/j3QBCZ
         7Vz95SXsh5QlTVOJy2gMxBzBusLPR53RyRHVbkg45yE1sS2HmCD9369gmO69mJe+s/mr
         MYwRVG3FoJBnHJA8wXyTDgL7YBX7N8mmxGeNJvyrae3SqDNo4RwMZ0AZfN4pbWwyhzW2
         NCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935039; x=1797539839;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FREmIyrZXipYIxDIHGFzrjs0MgkASuAyqWbsVu3UiKw=;
        b=j6VUigvC1igmjNgipAr8PNJHs2opeAVgQUdII+ZlKHe3OwBr88x32ZNBdfDkrl4/aH
         8ZLHFJOcnEbkRxYI8OFMLk3eerFXxKbNMLLnk0PTLCeCgjnjWq8kPS0BsVJeqRKNHVIb
         7ZM2E/iH1GsyWBUgF0S0kdG4kmjZZ67SSoxNsDV6oUEJv/GV8E2xJViquwxv5C9QxcV4
         Zz0SMpMZAJwWAQjGR4e2B8HGUNZNNNP1syZhyRdpKzo98pLQTTbf0hb3JsREflZgj5VQ
         Nb0+bzu3s+4t1+YkaEUDobB/DL5Gk3ZAQmy9o50fd/0w2c4FTBhVL8WIkami5IyFhY/W
         f/PA==
X-Forwarded-Encrypted: i=1; AL+hErET/2hn1TZINMuGloFAhPhpatGUYLw3QRxkMhMhY9E7dCpi679DiUNCSVZM+TstbWI2Y6zpArE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP7qYVO9Zuj/myrH2QFPuWSC15J86s7MIeTe2cQVL5cXdXFECV
	j+fX90QQvAx8f9jPIxJyWFvby4F8/klJ64tg4fPQboQ0zMUT6u9M5ZZj
X-Gm-Gg: AZFdTZe/T+f6T0vXfRK9cGec+7nPJ3k1g++Ttcu0g6eJJKOZwbpCdYEib5T0g9SWDlN
	O0TsCgtk1xRvuEb9+4v3diB3G2hbD6Nn4vbifQG/TfOcIiEI0ztLy7ZPCa7H6vzotCFIM09+Qkl
	xBMONDy4SRSlqjXZxcZKccSaUBgf+JkoovKRvB6t6dMiiYYoIzGN4b9pVPZHFF/+jmsdZth/rYd
	BMwYt2k49Iz7o4ORYca1SbhauJKAc8wbb9Mo2ZyIgm1Ak6cMgllUpjc2f8lQ1x+s+pa5CuDXmQy
	aN9AORboXlVJ+MOLOUAmmWZTBLpNjuoOhXK1t5G2+5oqw9FBCxR31mEmwxuliGS38E5WkrzvrQI
	HUlWFiMDJFs5SHKW8YHuchf0DUNZK+HLWMbRxAp2Hxf0eTeF7NKk6q+xUYbWWrmMuFoWot4o8L4
	Ed66KufC0IJfi2bmOHtrFEx39YhuWPSo6kH8rletzZ9SxL4KRmZlZPIWtgZl3xr6tQHDDUiez5S
	mpSIznVnG8WK4ME+nDGYvPgQ+QDnck/liQhCF460eIiPGC3vgU6B3ST8fwhdjgOLv8tw1x5uiYU
	GGSV5qbuHejJeTnnYbRV4DXzRRb0eE56JfO47gw/+0qk2Rn05FDUAvC/7DnayG+nq+gLf8L5e6A
	n5b8g/XKHJobCJdb0QW9MTmhx48UxzOAey2wosxe6j1zkqX2mldYjh/s=
X-Received: by 2002:a05:6122:312a:b0:5f0:4b92:93ff with SMTP id 71dfb90a1353d-5f06766977cmr562965e0c.20.1796935039269;
        Thu, 10 Dec 2026 12:37:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f067a5622csm207280e0c.4.2026.12.10.12.37.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:37:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 12:37:11 -0800
Message-Id: <DNHCB1ELJQSW.A9T0VTSJJKCI@gmail.com>
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, <bpf@vger.kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>, "Eric Dumazet"
 <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo Abeni"
 <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>, "Simon
 Horman" <horms@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>, "Jakub
 Sitnicki" <jakub@cloudflare.com>, "Sechang Lim" <rhkrqnwk98@gmail.com>,
 "Michal Luczaj" <mhal@rbox.co>, "Mattia Meleleo"
 <mattia.meleleo@coralogix.com>, "Kuniyuki Iwashima" <kuniyu@google.com>,
 <linux-kernel@vger.kernel.org>, <netdev@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev>
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 09, 2026 at 01:44 AM Jiayuan Chen <jiayuan.chen@linux.dev> wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.

strparser is only one part of it.
Let's disable both sockmap and strparser.

The numbers are the patches of your series in [1]:

  bug                                       this patch  diff below
  ----------------------------------------  ----------  ----------
  1: copied_seq passes rcv_nxt              gone        gone
  1: recvmsg() moves copied_seq back        stays       gone
  3: empty sk_msg blocks recvmsg()          stays       gone
  4: UAF of psock->cork with two senders    stays       gone
  5: old data after reconnect               stays       gone
  6: redirect locks child before accept()   stays       gone
  6: map free locks child before accept()   stays       stays
  7: apply_bytes after a partial redirect   stays       gone
  EPIPE on a bare FIN                       stays       gone

I think the maps have to stay. sk_lookup progs have no other way to pick
a socket for bpf_sk_assign().

> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,

So users will drop the parser and hit the last bug in the table.
The verdict prog in map_sockmap.rst does:

  return bpf_sk_redirect_map(skb, &sock_map_rx, idx, 0);

With a parser it never sees a bare FIN. Without a parser:

  tcp_read_skb()               bare FIN, skb->len == 0
    sk_psock_verdict_recv()    the prog redirects the skb
  sk_psock_backlog()           on the target
    ret = skb_send_sock()      0
    if (ret <= 0)              EPIPE, clears SK_PSOCK_TX_ENABLED

After that the target drops every redirected skb. Eli reported it:
https://lore.kernel.org/bpf/20261025-sockmap-bare-fin-v1-0-bb8feae7c4a7@eliskeggs.com/

create_sample_sockmap() in the same doc fails at its first attach now.
Pls say in the doc that these progs are disabled.

> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The

DENYLIST is enough for the bpf tree.
Delete the tests together with the code in bpf-next.
Same for "bench sockmap". Its --rx-strp fails with this patch already.

> -CONFIG_BPF_STREAM_PARSER=y

Three more files set it. Pls drop it there too:

  tools/testing/selftests/hid/config
  arch/loongarch/configs/loongson32_defconfig
  arch/loongarch/configs/loongson64_defconfig

Pls respin as [PATCH bpf v3] with all four attach types disabled.

The diff replaces your patch. The configs and the doc are missing.
It compiles, netns_cookie.c with a stub skeleton. I didn't run it:

diff --git a/net/Kconfig b/net/Kconfig
index 76ab44a..242b2d5 100644
--- a/net/Kconfig
+++ b/net/Kconfig
@@ -357,10 +357,15 @@ config BQL
 	select DQL
 	default y
 
-config BPF_STREAM_PARSER
-	bool "enable BPF STREAM_PARSER"
+config BPF_SOCKMAP_PROGS
+	bool "enable sk_skb and sk_msg programs on sockmap"
 	depends on INET
 	depends on BPF_SYSCALL
+	depends on BROKEN
+
+config BPF_STREAM_PARSER
+	bool "enable BPF STREAM_PARSER"
+	depends on BPF_SOCKMAP_PROGS
 	depends on CGROUP_BPF
 	select STREAM_PARSER
 	select NET_SOCK_MSG
diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index ac62174..f3cb280 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -1496,7 +1496,7 @@ static int sock_map_prog_link_lookup(struct bpf_map *map, struct bpf_prog ***ppr
 	struct bpf_prog **cur_pprog;
 	struct bpf_link **cur_plink;
 
-	if (!progs)
+	if (!IS_ENABLED(CONFIG_BPF_SOCKMAP_PROGS) || !progs)
 		return -EOPNOTSUPP;
 
 	switch (which) {
diff --git a/tools/testing/selftests/bpf/DENYLIST b/tools/testing/selftests/bpf/DENYLIST
index f748f2c..3898c95 100644
--- a/tools/testing/selftests/bpf/DENYLIST
+++ b/tools/testing/selftests/bpf/DENYLIST
@@ -1,6 +1,18 @@
 # TEMPORARY
 # Alphabetical order
 get_stack_raw_tp    # spams with kernel warnings until next bpf -> bpf-next merge
+mptcp/sockmap
+ns_current_pid_tgid_sk_msg
+sockmap_basic/*channels
+sockmap_basic/*msg*
+sockmap_basic/*query
+sockmap_basic/*recover*
+sockmap_basic/*skb_verdict*
+sockmap_basic/*zc
+sockmap_listen/*orphan_child
+sockmap_listen/*redir*
+sockmap_redir
+sockmap_strp
 stacktrace_build_id
 stacktrace_build_id_nmi
 task_fd_query_rawtp
diff --git a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
index e00cd34..dcccfa0 100644
--- a/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
+++ b/tools/testing/selftests/bpf/prog_tests/netns_cookie.c
@@ -17,7 +17,7 @@ void test_netns_cookie(void)
 	LIBBPF_OPTS(bpf_prog_attach_opts, opta);
 	LIBBPF_OPTS(bpf_prog_detach_opts, optd);
 	int server_fd = -1, client_fd = -1, cgroup_fd = -1;
-	int err, val, ret, map, verdict, tc_fd;
+	int err, val, ret, tc_fd;
 	struct netns_cookie_prog *skel;
 	uint64_t cookie_expected_value;
 	socklen_t vallen = sizeof(cookie_expected_value);
@@ -36,12 +36,6 @@ void test_netns_cookie(void)
 	if (!ASSERT_OK_PTR(skel->links.get_netns_cookie_sockops, "prog_attach_sockops"))
 		goto done;
 
-	verdict = bpf_program__fd(skel->progs.get_netns_cookie_sk_msg);
-	map = bpf_map__fd(skel->maps.sock_map);
-	err = bpf_prog_attach(verdict, map, BPF_SK_MSG_VERDICT, 0);
-	if (!ASSERT_OK(err, "prog_attach_sk_msg"))
-		goto done;
-
 	tc_fd = bpf_program__fd(skel->progs.get_netns_cookie_tcx);
 	err = bpf_prog_attach_opts(tc_fd, loopback, BPF_TCX_INGRESS, &opta);
 	if (!ASSERT_OK(err, "prog_attach_tcx"))
@@ -75,13 +69,6 @@ void test_netns_cookie(void)
 		goto cleanup_tc;
 
 	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sockops");
-
-	err = bpf_map_lookup_elem(bpf_map__fd(skel->maps.sk_msg_netns_cookies),
-				  &client_fd, &val);
-	if (!ASSERT_OK(err, "map_lookup(sk_msg_netns_cookies)"))
-		goto cleanup_tc;
-
-	ASSERT_EQ(val, cookie_expected_value, "cookie_value_sk_msg");
 	ASSERT_EQ(skel->bss->tcx_init_netns_cookie, cookie_expected_value, "cookie_value_init_tcx");
 	ASSERT_EQ(skel->bss->tcx_netns_cookie, cookie_expected_value, "cookie_value_tcx");
 	ASSERT_EQ(skel->bss->cgroup_skb_init_netns_cookie, cookie_expected_value, "cookie_value_init_cgroup_skb");
diff --git a/tools/testing/selftests/bpf/test_maps.c b/tools/testing/selftests/bpf/test_maps.c
index 6a2641e..6605372 100644
--- a/tools/testing/selftests/bpf/test_maps.c
+++ b/tools/testing/selftests/bpf/test_maps.c
@@ -907,6 +907,10 @@ static void test_sockmap(unsigned int tasks, void *data)
 
 	err = bpf_prog_attach(parse_prog, map_fd_rx,
 		      BPF_SK_SKB_STREAM_PARSER, 0);
+	if (err == -EOPNOTSUPP) {
+		skips++;
+		goto out_close;
+	}
 	if (err) {
 		printf("Failed stream parser bpf prog attach\n");
 		goto out_sockmap;
@@ -1124,6 +1128,7 @@ static void test_sockmap(unsigned int tasks, void *data)
 		goto out_sockmap;
 	}
 
+out_close:
 	/* Test map close sockets and empty maps */
 	for (i = 0; i < 6; i++) {
 		bpf_map_delete_elem(map_fd_tx, &i);

pw-bot: cr
