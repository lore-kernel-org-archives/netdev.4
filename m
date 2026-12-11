Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992518;
	b=Wdw9cdKVRebuFXUoPSjsQrD9GK1y3ShR9AT0jOC7xMz1CBHPnZeAvuz6o9VpWq+qHwnX
	 qV/bEneqAxGhZS1gzHpY7wlj0vTROBpLpinV+03n2kgZkhS9qG9kfTEEyLZTVDb5XE+ud
	 r6P31JJg4ZD0Yq4OW+GDPTBItAtob/pwoe5aaYnX2mHYgovNRF12aq93Sl9D0KdT6YCt6
	 LC3T5vdlICw/JA0aohcTK+/jBNTBaHS+Gy8ScjQ+JzGIgS0nldtFbQZcGFdwkbUrpSXTA
	 d1n2qAYdJuDFsuyfPtBhnPGBA0EVEeXtSC19QWGAwm5m+cexMjVGad34AaakaUuABkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
	b=A1zaCKdQibSHK9vfayTh2HRuQYu8pg7k1j9Cj8cLXEFPZ64Bgtzi071Dv4MocKosg65e
	 sz1OvVImfkFaP4TRLitTmBUPM9AC1G9BZ9jWtyaZf9dN2KiIe0AtSFJPWOaCB8CEuY8SU
	 F98UM/kXjqNal6kf7SYY/gNIHuOXVU8vz8l/gaIWCvzevdj37oWdlwbrjVFRzqy29rt9K
	 op7LpMb7H9IaNy5H69mVpHYCMtX83E8EaFsqcaWjddweDHelt8EL9QDlpgd0+kLis4VXN
	 n1seHLTzEnEDXqabK6jswf/8Np4+yurkZLpZSITCT5BU5ayS5GVxJt3hg0qRJ83UpTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TeZ14dTo;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F40606A6B3
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 12:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F40606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=TeZ14dTo
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so551404f8f.3
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1796992516; x=1797597316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
        b=TeZ14dTo8zEz0ZCkdDNwOHfhBpNUXfJVipvDFxo1pSIq88kz6sHeCSNm1HMS+FHJRE
         4xCIFiHYBXawT3uBeGlDsnTcSwqvl2ctirVq78EKwMPlH1A7V65LbKKpKdM1mcIhQMUj
         gPUfrdibbvL7GDo5rESm/WNXaRhejXNs9oScAEyzKByPnpkkYb94iqYHYRh+40OdVOkY
         Z5vW1jZcfjqjWKJqU6AT5iTrwycuBeVRye5AcGGNGbtBx1pageUpFEgtJK75PaK3w8q4
         kPSmMlP5UMoGEJoH4SfqEpm2wA5C+6lAwMEIr4QiY7R3U9WPRqgkD2nK05XvEfnMv9Zj
         0jQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796992516; x=1797597316;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HrZnvxdOK2XWJ0Fsl21tx18WX5fj51lkVjFEZorqHhg=;
        b=eNV2W1oLs6y5nDAVr4OD05LB8ii5Hn50PN5OsbrdP6jUDMlENgtnVVHtKVtHJyMtMJ
         QFZkEAeacuZ5MHSiIWZ8sLVD0B9vtd3iwMLRrIfkZEYSGW2d3sMRsmRM/7VK3szfqV6Y
         dppeZ0mbVHaSeYuHek84MMbww/WQINS8aAzfFMzMydkiQEGo3N/Ho8K6iwwo6l4fEs51
         MDNHbW3U6dT/wn6dxsscgW6Bnd2ye+6mcHeafqondSpGi/HdZI+rWSXKxr83qZPaXEU2
         uprfGG4igQ5/KSChnXBXeV2a5zDBmG0q8rEX5OqFahgOFYcWNCWIsBrcnmiGfw8ucYBh
         nAiw==
X-Forwarded-Encrypted: i=1; AL+hErFw3ZFCWikfo80BF9gvWiYhUpW8I3YCFFA9e5vc53LfsApEEhqJ1FhzBICOg3RtLPz5rWaJMIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FFcCLq9yD4Tdvf79fyAwl/KPSDY7gBCHQNu7maVQMhxNi+Bf5
	33cHWrGd7skB1F1FRPPjWASFMOBxieidizPMEWPYu1S96heF0rHAGbtS8FYcQLzbl5s=
X-Gm-Gg: AZFdTZeUHU60XsUd/u3dWxnvMj3qRP1ndriaJaKitcZPppUC+VYWODK1JxUTyu39cBN
	oZlQ3iUgnX2Il1d0tKAHfryg1nNUtuO1Le2Itnjru4mo/ADHfcqWHZj2eS5gWbupzodYXDCjHs+
	b7I2tC20ZP7Wor8/n8GYStjHxUjHHyIq/TKD+mA98w+t+kwPTNR0CodDvZEAzxC9MD4ZBZmTYq8
	wENOynxq59duGThU1xfeBw972dsYLLw++ELCMHmbnNvAzG2yTv3ERClUmso9QmN0iI7TIB45KJw
	jBiH++AvzpY6RQjlZ2Ws+LzqjQCZ4zaJQw/HfJWlh/soS/Hk2/AAGZE9/DQ6nVCD74LD80LE3QF
	1SAcgiLVm2zI69wSLcmUPuQKGuY6lwlFt7V26m50hZu+kaPk1k1aI7RMEn/BcnhqVxwN6oTWw0d
	6210yBfk+vKmlKXETxY4NN/1xUHqv1SyPs/tfkoe5KH1BNFr0jRmHzu04PGSQxeKrRBvcGDju02
	PkLRupA5D2n9EPoJnGgcBy8rrazG/wuxOszeWem5xS4kd7OquGtnKx+KfMfsNQjf6Usc6Qirmxv
	WNg6ATZzeDZBjb0a4rnLMzvb6fc+mCcDLAcXwvIfNBS9Mi5hBmQ=
X-Received: by 2002:a05:600c:8b0e:b0:4bc:2bf9:ed2c with SMTP id 5b1f17b1804b1-4bc2bf9eeb5mr28133465e9.4.1796992516068;
        Fri, 11 Dec 2026 04:35:16 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e341f72807sm4892426f8f.30.2026.12.11.04.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:35:15 -0800 (PST)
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
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next 12/15] libbpf: support XDP multi links
Date: Fri, 11 Dec 2026 14:30:41 +0200
Message-ID: <20261211123044.4037985-13-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211123044.4037985-1-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org>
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

Applications need a way to create XDP multi links without building
BPF_LINK_CREATE by hand, as bpf_program__attach_tcx() provides for tcx.
Add bpf_program__attach_xdp_multi() and pass the relative program or
link, expected revision and mode for BPF_XDP_INGRESS link creation.
Name the new attach type.

SEC("xdp") programs are loaded with expected_attach_type BPF_XDP, but a
multi link is created with BPF_XDP_INGRESS, so split
bpf_program_attach_fd() into bpf_program_attach_fd_type(), which takes
the attach type explicitly.

The mode is required. A tcx program gets its direction from its attach
type, but an XDP program carries no mode, so the caller passes
XDP_FLAGS_SKB_MODE or XDP_FLAGS_DRV_MODE in opts. The kernel rejects
NULL opts or a zero mode with EINVAL. Placing the mode last in
bpf_xdp_multi_opts matches bpf_link_create_opts.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
Notes to Sashiko:
 - A NULL prog with ifindex 0 dereferences prog->name in the warning.
   Same as bpf_program__attach_tcx(); libbpf attach APIs do not take
   NULL programs.
 - NULL opts pass mode 0, which the kernel rejects with EINVAL. The
   mode is required on purpose, as an XDP program carries no mode;
   documented in xdp-multi.rst.
 - No pr_warn() for mode 0; the kernel's EINVAL is deliberate and the
   mode requirement is documented in xdp-multi.rst.
 - expected_revision does not cover replacing the legacy program. By
   design: the revision guards multi link placement, and the legacy
   program sits at a fixed tail that cannot be a BPF_F_BEFORE or
   BPF_F_AFTER reference; documented in xdp-multi.rst.

 tools/lib/bpf/bpf.c      | 17 ++++++++++++
 tools/lib/bpf/bpf.h      |  6 +++++
 tools/lib/bpf/libbpf.c   | 57 ++++++++++++++++++++++++++++++++++++----
 tools/lib/bpf/libbpf.h   | 15 +++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 5 files changed, 91 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a..447f758497ea 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -953,6 +953,23 @@ int bpf_link_create(int prog_fd, int target_fd,
 		if (!OPTS_ZEROED(opts, tcx))
 			return libbpf_err(-EINVAL);
 		break;
+	case BPF_XDP_INGRESS:
+		relative_fd = OPTS_GET(opts, xdp.relative_fd, 0);
+		relative_id = OPTS_GET(opts, xdp.relative_id, 0);
+		if (relative_fd && relative_id)
+			return libbpf_err(-EINVAL);
+		if (relative_id) {
+			attr.link_create.xdp.relative_id = relative_id;
+			attr.link_create.flags |= BPF_F_ID;
+		} else {
+			attr.link_create.xdp.relative_fd = relative_fd;
+		}
+		attr.link_create.xdp.expected_revision =
+			OPTS_GET(opts, xdp.expected_revision, 0);
+		attr.link_create.xdp.mode = OPTS_GET(opts, xdp.mode, 0);
+		if (!OPTS_ZEROED(opts, xdp))
+			return libbpf_err(-EINVAL);
+		break;
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		relative_fd = OPTS_GET(opts, netkit.relative_fd, 0);
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index dcda58ea9cb2..23993a222001 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -474,6 +474,12 @@ struct bpf_link_create_opts {
 			__u32 relative_id;
 			__u64 expected_revision;
 		} tcx;
+		struct {
+			__u32 relative_fd;
+			__u32 relative_id;
+			__u64 expected_revision;
+			__u32 mode;
+		} xdp;
 		struct {
 			__u32 relative_fd;
 			__u32 relative_id;
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index 11768129e5db..15507dab65d9 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -123,6 +123,7 @@ static const char * const attach_type_name[] = {
 	[BPF_XDP_DEVMAP]		= "xdp_devmap",
 	[BPF_XDP_CPUMAP]		= "xdp_cpumap",
 	[BPF_XDP]			= "xdp",
+	[BPF_XDP_INGRESS]		= "xdp_ingress",
 	[BPF_SK_REUSEPORT_SELECT]	= "sk_reuseport_select",
 	[BPF_SK_REUSEPORT_SELECT_OR_MIGRATE]	= "sk_reuseport_select_or_migrate",
 	[BPF_PERF_EVENT]		= "perf_event",
@@ -15050,11 +15051,11 @@ static int attach_lsm(const struct bpf_program *prog, long cookie, struct bpf_li
 }
 
 static struct bpf_link *
-bpf_program_attach_fd(const struct bpf_program *prog,
-		      int target_fd, const char *target_name,
-		      const struct bpf_link_create_opts *opts)
+bpf_program_attach_fd_type(const struct bpf_program *prog, int target_fd,
+			   const char *target_name,
+			   enum bpf_attach_type attach_type,
+			   const struct bpf_link_create_opts *opts)
 {
-	enum bpf_attach_type attach_type;
 	struct bpf_link *link;
 	int prog_fd, link_fd;
 
@@ -15069,7 +15070,6 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 		return libbpf_err_ptr(-ENOMEM);
 	link->detach = &bpf_link__detach_fd;
 
-	attach_type = bpf_program__expected_attach_type(prog);
 	link_fd = bpf_link_create(prog_fd, target_fd, attach_type, opts);
 	if (link_fd < 0) {
 		link_fd = -errno;
@@ -15083,6 +15083,17 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 	return link;
 }
 
+static struct bpf_link *
+bpf_program_attach_fd(const struct bpf_program *prog,
+		      int target_fd, const char *target_name,
+		      const struct bpf_link_create_opts *opts)
+{
+	enum bpf_attach_type type = bpf_program__expected_attach_type(prog);
+
+	return bpf_program_attach_fd_type(prog, target_fd, target_name, type,
+					  opts);
+}
+
 struct bpf_link *
 bpf_program__attach_cgroup(const struct bpf_program *prog, int cgroup_fd)
 {
@@ -15170,6 +15181,42 @@ bpf_program__attach_tcx(const struct bpf_program *prog, int ifindex,
 	return bpf_program_attach_fd(prog, ifindex, "tcx", &link_create_opts);
 }
 
+struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts)
+{
+	LIBBPF_OPTS(bpf_link_create_opts, link_create_opts);
+	__u32 relative_id;
+	int relative_fd;
+
+	if (!OPTS_VALID(opts, bpf_xdp_multi_opts))
+		return libbpf_err_ptr(-EINVAL);
+
+	relative_id = OPTS_GET(opts, relative_id, 0);
+	relative_fd = OPTS_GET(opts, relative_fd, 0);
+
+	if (!ifindex) {
+		pr_warn("prog '%s': target netdevice ifindex cannot be zero\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+	if (relative_fd && relative_id) {
+		pr_warn("prog '%s': relative_fd and relative_id cannot be set at the same time\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+
+	link_create_opts.xdp.expected_revision =
+		OPTS_GET(opts, expected_revision, 0);
+	link_create_opts.xdp.relative_fd = relative_fd;
+	link_create_opts.xdp.relative_id = relative_id;
+	link_create_opts.xdp.mode = OPTS_GET(opts, mode, 0);
+	link_create_opts.flags = OPTS_GET(opts, flags, 0);
+
+	return bpf_program_attach_fd_type(prog, ifindex, "xdp_multi",
+					  BPF_XDP_INGRESS, &link_create_opts);
+}
+
 struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts)
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..23e310617cbf 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -973,6 +973,21 @@ LIBBPF_API struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts);
 
+struct bpf_xdp_multi_opts {
+	size_t sz;
+	__u32 flags;
+	__u32 relative_fd;
+	__u32 relative_id;
+	__u64 expected_revision;
+	__u32 mode;
+	size_t :0;
+};
+#define bpf_xdp_multi_opts__last_field mode
+
+LIBBPF_API struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts);
+
 struct bpf_cgroup_opts {
 	/* size of this struct, for forward/backward compatibility */
 	size_t sz;
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index 2f257707db6c..e666d942d87f 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -477,6 +477,7 @@ LIBBPF_1.8.0 {
 LIBBPF_1.9.0 {
 	global:
 		bpf_get_next_id_opts;
+		bpf_program__attach_xdp_multi;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
-- 
2.47.3

