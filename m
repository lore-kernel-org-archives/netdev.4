Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514883;
	b=c9EK0LPQf1FOG0ZzcvgRORwsS9Ax3tnlREaGinaJnlsZ0ncoJMfydzPkLDbrc1JwCxkh
	 AyhliaywcWRu15ItTSmhB0W+F9v7CRPd2X68xsZq/BLDb1pZ3D7d9nTCtM1IzSXyO088K
	 I5yEJm+nQIPChUSB6fBsFH1+LRw6V7Ra1im1byRdZpw0o6C0SrGrqTp2zVmj9r89m0yJA
	 wH3+5jfq6GxThCU2JmdZBrrtVbtDecNdg52qQuJaxVEFYTHfEDX1gRd54Jkei2WGfTJEb
	 zWq+uCXMAo9WRCVCRBP6Tnn09IwAIVy/OGVo8386TOmjT4YrrJBClZu63pEXo+ongsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
	b=4rvQZsRQUVP8wXYVKENfJK4OUCUOfuYh/x6rj2zwfzZQSTN2jFw/+HuBobNYfScJhmw/
	 ExYcyGnw7Gf5i3/cUXLQvLzQKJqubPxC101d51UGF2g3GDgz96KkSj2t57GSScO3NW97i
	 5Ftg5dQp00kxk3pjV4vbvJKUDfPKv3LETXHTin5HKZE/izGwNdRknk5SrbVQKJXOSrlG0
	 QQP69e7dBUhRQ4bApBWYmp43AMXsE1HCged9UzirfHu10nEkeZT74cxvzrDIDBNnfDC2k
	 l/vQeaGlmEq+5O3fEniRYNxiM9Jxj6SooBiaEv3cElKZa8sR872ooIQVmR8L0fRU4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B+p6W0xj;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2656B606A684
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2656B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=B+p6W0xj
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so7905475e9.1
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514881; x=1798119681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
        b=B+p6W0xjbQS1znuk7ac/b6bXRTxDwZx7DWzVl9OuZZr8eGc1ATGNj3yj1dGNaECV7q
         Hk996SHr+6ETca21+msrEhABi5Xaa1YBY0q2m+Kp/sesZhXkhMe/a5UqWvsbv+/LVqDa
         AOL+9ch3nY1VWkrs//f6XJq7+h0mmOPn2gY77nNhiOgsOkzdG2tGMwiJp/WrxlgD6VHe
         G3dJQbQPsZ9q28P8baEf0fu3ytKSQsYZ/ajPVn3YhNkXm9f3UDRupcVteQXw0OHO8mhr
         VETqH+v1CfaHF4E/G6N/09EPmSTYG2QAKJXb61FnMY0pdLwi/otVtRtVOltLHj2sCQHT
         GDSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514881; x=1798119681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r5HPmPfNINgZeiffdfpHuuqfOqNUlC7saHWKvykZpQQ=;
        b=pjzsK7xnLoocNG6khxQiE09sHjA0Eak2ncX7dhITs6ozNV65Vfi19wYr+inwlGpFOe
         y+N+t7hu5BiQu+S+pf6Bk3JxqarTPjIrcy/z38HOWPm0Q2o7R/ESk+hInL7vivYq4eNJ
         mrMXE5XtA1wGrlVvKWCVTMeOUWIfmP07eoWO4GE44ju3npWUuLb1Ba8FLA6Fv/d/3aA+
         vJneP+7eNTyTPVf6KEvCIFFF6JPt3LJ3hh1zhkjgPeaV4FA9mMCxQYF3MK8XBwpAgML8
         hO90hEUiz3Jsns5GRwq3BR3jsyOW+WqtvNfB9J2wWJrH4eH4e99wMfp19XQteCKN/K4o
         29MA==
X-Forwarded-Encrypted: i=1; AL+hErFgZo790dhVPN3M/01DP4LQuChKeaBXuTvWICItKX+yE6Fuj1mHUgArPxRmR1YkRmUfAjSnTYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgISNatHmMGTpWFvrGQVDZsdy3mjMGhyERpfplJ1jBxZG24v97
	1bWRIsYB8uuUtt4ac/J0O7gE8C4TlDVHQIixKXiMRSFdhQReVTScJzxhfRYpM7ChFUc=
X-Gm-Gg: AZFdTZcGwyoyolTS3PUdhTr95BS8mN2rWR7xHd5aSmR5/1yF001swFhOPAdzOUuAYu3
	nwOcY8GNhfS/cyGe40MNm+5vK1nGnUbWggKYicIsdv/4VXOki/a+Tz9HNDFzfWFRZYCg3dLEMC+
	7g0gWOVKSkKldTvPbld0sO/0qNW4tmVvDVzlTbUz41FR7o4LsX1SPf591+eIL2iaDgdVHI8xBYS
	SJMXEeto8fIPHWN0u3+qtaoGdEngj9bDE6TGqTfsvFmt5sAyWwk2jDcyW8nFEl4nRGGPmyw3lzE
	QDa3SNlqq8MkshxkgrEXuNSUWZiahoLwxsQWRWDHCXmsWdGiUQY3dLfPZ1nY7OFsg8UcF4kz7WR
	6wqEIb/9NPmhfQixU9fGP7l7UQsdsSQ3nBUZswfHzYpjhkYqJhTSRPevInSvjO1WmAbeZ4rpZlG
	n7zzhtdmmwqgLKb0+WADhf2/4AFGTGKLkU4EL+TY9xyoqY1xId9yOZLdOlLtHeaR0a39+2EjuOF
	HrffroXw+qz1s5jGLWA5Fx48PCgKTWwsI4PLoYFUMOnaSR8n3GIgJtQf6JgbH15m3TgPY/oW6vB
	GSrS7qgbwp2vrO5OsXpK7cePOJevIujnxQJIUCYJszbW29AEbZq3VLzXTYNklAc5q7/hn0CL
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr39282245e9.15.1797514881483;
        Thu, 17 Dec 2026 05:41:21 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8bfe1070sm254817725e9.15.2026.12.17.05.41.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:20 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 12/12] Documentation: bpf: describe XDP multi attachment
Date: Thu, 17 Dec 2026 15:41:02 +0200
Message-ID: <20261217134102.1002987-13-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Document the attachment, ordering, verdict and query semantics of
BPF_XDP_INGRESS links, including how they interact with the legacy XDP
program.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v3:
 - Document that the mode is required, that the legacy program cannot
   be a placement reference and does not change the revision, and that
   the chain stays when the legacy program cannot be reinstalled
 - Fix the execution order (chain order, not attach order), the
   fragment rule with a legacy program attached, and the generic mode
   reporting of the chain program and of invalid actions
v2:
 - The revision and the fragment support of a native chain reset when
   the chain is removed with the last multi link (sashiko)
 - Describe the query of multi links only, XDP_NEXT as the
   bpf_redirect_map() lookup failure action, and drop the CAP_NET_ADMIN
   requirement (Alexei)
---
 Documentation/bpf/index.rst     |   1 +
 Documentation/bpf/xdp-multi.rst | 112 ++++++++++++++++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 Documentation/bpf/xdp-multi.rst

diff --git a/Documentation/bpf/index.rst b/Documentation/bpf/index.rst
index 638a00d42bc2..8a4bb28ecffa 100644
--- a/Documentation/bpf/index.rst
+++ b/Documentation/bpf/index.rst
@@ -34,6 +34,7 @@ that goes into great technical depth about the BPF Architecture.
    linux-notes
    other
    redirect
+   xdp-multi
 
 .. Links:
 .. _BPF and XDP Reference Guide: https://docs.cilium.io/en/latest/bpf/
diff --git a/Documentation/bpf/xdp-multi.rst b/Documentation/bpf/xdp-multi.rst
new file mode 100644
index 000000000000..7ffcdc5ecfa0
--- /dev/null
+++ b/Documentation/bpf/xdp-multi.rst
@@ -0,0 +1,112 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+XDP multi attachment
+====================
+
+The ``BPF_XDP_INGRESS`` attach type lets several applications attach XDP
+programs to the receive path of one network device. Each attachment is a
+``BPF_LINK_TYPE_XDP`` multi link. The existing netlink and ``BPF_XDP`` link
+interfaces keep managing a single legacy program on the same device and mode.
+Their ``XDP_FLAGS_UPDATE_IF_NOEXIST`` and ``XDP_FLAGS_REPLACE`` flags only
+apply to the legacy program, and removing the legacy program leaves the multi
+links attached.
+
+Attaching
+=========
+
+Use ``BPF_LINK_CREATE`` with ``BPF_XDP_INGRESS`` and the device's ifindex.
+``link_create.xdp.mode`` is required: set it to ``XDP_FLAGS_SKB_MODE`` for
+generic XDP or ``XDP_FLAGS_DRV_MODE`` for native XDP. Any other value,
+including zero, is rejected with ``EINVAL``. Native mode requires a driver with
+XDP support. Stacked devices propagate the attachment to their lower devices in
+the same way as a legacy native program.
+
+A link is appended by default. ``BPF_F_BEFORE`` and ``BPF_F_AFTER`` place it
+relative to another multi link, given by the link or its program through
+``relative_fd`` or, with ``BPF_F_ID``, ``relative_id``. Set ``BPF_F_LINK`` if
+the reference names a link. The legacy program cannot be a reference.
+``expected_revision`` rejects the request with ``ESTALE`` if the attachments
+changed since the revision was queried. Zero skips the check.
+
+``BPF_LINK_UPDATE`` replaces a link's program in place. A link is released
+with ``BPF_LINK_DETACH`` or when its last reference is dropped. A chain holds
+up to 63 links.
+
+Removing the last multi link removes the chain and reinstalls the legacy
+program, if one is attached, in its place. If the reinstall fails, the
+chain stays and runs only the legacy program.
+
+Execution order
+===============
+
+Multi links run in chain order, as reported by the query, followed by the
+legacy program if one is attached. A program returns ``XDP_NEXT`` to continue
+with the next program. ``XDP_NEXT`` from the last multi link, with no legacy
+program, results in ``XDP_PASS``. Any other verdict ends the chain. Each
+program sees the packet geometry changes made by the programs before it.
+``XDP_NEXT`` is also accepted as the lookup failure action of
+``bpf_redirect_map()``, so a program can redirect to an ``AF_XDP`` socket or
+device when the map has an entry and let the chain continue otherwise.
+
+The legacy program keeps its original verdict semantics: whatever it returns
+is the final verdict, including a return value of ``XDP_NEXT``, which is
+treated as an invalid action.
+
+Native members and the legacy program must agree on fragment support.
+Without a chain, the first multi link must match the legacy program, if one
+is attached. A native chain keeps the fragment support of its first multi link
+for as long as it exists. Generic mode chains require linear packets, so they
+cannot be attached while TCP header-data split is enabled on the device, and
+header-data split cannot be enabled while one is attached.
+
+Unregistering the device detaches all multi links. Open or pinned links can
+still be inspected afterwards, but no longer report a device or mode.
+
+While a chain is installed, the driver, or the stack in generic mode, runs an
+internal chain program. Invalid-action warnings and XDP tracepoints report that
+program, which has no ID or name, rather than the program that returned the
+verdict. Attach ``fexit`` to a member program to see its verdicts.
+
+Query
+=====
+
+``BPF_PROG_QUERY`` with ``BPF_XDP_INGRESS`` reports the multi links of a
+device in execution order, in the same format as tcx. Native and generic XDP
+cannot be active on a device at the same time, so the query reports the mode
+that has multi links. The legacy program is reported by rtnetlink as before.
+
+``revision`` changes when multi links are attached, detached or updated,
+not when the legacy program changes while multi links are attached. It is
+one while the device has no chain and restarts at one when the chain is
+removed.
+
+rtnetlink reports a mode as attached while it has multi links. The program
+ID attributes are only present for a legacy program, so a device with only
+multi links reports an attached mode without a program ID.
+
+``bpf_link_info.xdp.attach_type`` is ``BPF_XDP_INGRESS`` for a multi link and
+``BPF_XDP`` for a legacy link. ``bpf_link_info.xdp.mode`` is
+``XDP_FLAGS_SKB_MODE``, ``XDP_FLAGS_DRV_MODE`` or ``XDP_FLAGS_HW_MODE``, and
+zero once the link has no device. The link's fdinfo shows the same values.
+
+libbpf
+======
+
+``bpf_program__attach_xdp_multi()`` creates a multi link. ``mode`` is required
+and selects ``XDP_FLAGS_SKB_MODE`` or ``XDP_FLAGS_DRV_MODE``; NULL opts or a
+zero mode fail with ``EINVAL``.
+
+.. code-block:: c
+
+    #include <bpf/libbpf.h>
+    #include <linux/if_link.h>
+
+    struct bpf_link *attach_first(struct bpf_program *prog, int ifindex)
+    {
+	    LIBBPF_OPTS(bpf_xdp_multi_opts, opts,
+			.flags = BPF_F_BEFORE,
+			.mode = XDP_FLAGS_DRV_MODE);
+
+	    return bpf_program__attach_xdp_multi(prog, ifindex, &opts);
+    }
-- 
2.47.3

