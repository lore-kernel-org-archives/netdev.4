Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095217;
	b=CcJhGE+n5dn4l3/iK4l7YQlOtHFn5R1FVaRtFhtLPsA6DDP2CHqGnhcMpwj+6Asdb4hL
	 aWC0wdj593fNCMh3dNMoNasbGUNAGFVdvdWdVQ8dL+B63Dwy/woUSmKMlhMXe21ubd0xr
	 5KK3qyx6kHRyI5vrqj0LspJ+geEltMY5H0NFbEKgugDdzesPVs7b8nOE8ZE7lH1CjTtos
	 5dCWPD+8gNw9tbZZku/4cuntlIzErNMEg3ua/hE0Tnj8OHT3RgwOTQlqrB49HxbPlbYbS
	 ASO/TQmVzmw8kdQ0cxmkPc7EX3tnF0PjZAbTrHiBKdShuoDlqamiwkN4uYy3NrClXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095217;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
	b=Xy81cgdURPj7CJuCNCUBacLEu+a1QVsUOx5Vl2BCfIb95D2rpgym+wvU7De0G0y9iPkZ
	 Lxk6wqQm8gZ4sWTfdGGT/TP9P4PLJ43mduNnWTb75hXaFlwuaAkxqutQp1BiAKJJk7EbL
	 hMJ8DGAK57b0E/cD9QerFvh7IKD/kJzJw3/BpSikx2ZSxo52VuOn8s0KJu21m5KrrKl+/
	 QHcjTu3GFIDXmUARU3SdINTZyChtFfn4lBGK75YAaTjJyzeD5TLSrOIffvEhxGp+dF8t+
	 a88YekyA7CTMgOIdpXbFk/dP4AszxKEneenWI3NNxCsZ6VqBsTznHqCwb+KzFrrR/BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5RMYuAY;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D503A606A32E
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 03:20:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D503A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5RMYuAY
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so7353187a91.0
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 19:20:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796095215; x=1796700015; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
        b=W5RMYuAY+jGgJjNdUqxAXf/9X6HOj3dOyQ3TdInamH9BhqZRWiQjI4g9LxJTjwBbxE
         QqCU9zjJrgp+5j9SsMOY7Jvrmh8bw0NnDdLLZCfNZzHJTIlHkWn6VeW6RYiFtOsYORb+
         kGjoAJABtvTDbD1hM0WFutv5imkku+h5+sUCjaU+CnPcbMpilrgJwE0A5SLVI2Oh6HHM
         ZFxBz0NLEHjWgiM513FK3U4Lhkec4DaKE5iCyKpW6WxmniCm8v5VLcWfmK84HVDlStVg
         DRL1Zs0zybxeYf+Pr99cSjfd1wkwIFqXivWmRzhRsEXSHQmmuujDyeT3QIpJ9gaxy51I
         xwmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095215; x=1796700015;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HTlXHhkby36jEU33KPpRfKYNQdM/jW2GmvSxL9k7esU=;
        b=hjG8qsAalKQ/YyrblWpAUNbOx2C4/29pSajYpTNOXF2FDxBtM2uOexi4W2XhAUQDO9
         d+2GKeI0FM7aTr5YlBTtUXk95T8Od9IkvhWrOSWKROOu6ctAHk3o33bFMzb91jAJMe3k
         THraX4hON12Rb8aRMJtasR+I6hhpPtNdrwUb9Aa/fztk/K4z5THzfBCsxjn7fEzxKP9l
         /oMmRIRpkpZZSzEskrgSeGg1Z1h+FE/hXkkoodaATV3FNyyVbAmg2+UranpGPtvgJQaC
         ldrPqSl/0C2AKgi4BpD1eQjDCA1+GBM7m32fRDBPFZhmq21GJGUXvqOGKz/OKt+UWVuN
         lJIQ==
X-Gm-Message-State: APuU4Z9jbdVm16dZimUh+4eP96V2AV3xo+7Qagov8ZC8tMcx5m9DXZ5f
	b8r92wlNd0L4If4SCuDTBe4Yc1tA+51baZ6IUfI/7n4QfVnLfZlHUze4u2/Rzw==
X-Gm-Gg: AZFdTZf2qX0DAYdKPj1IZUiN1/EgrCSq4COGY3eEa/GJjNIAbXBXB/1vWXIwLCkJNOu
	DD1rz3Xae13AxcpvodoImvQjvITEBtSmyl+PdRS+hSpKdqrv6R9yDhmrnrT9dGptDUlK0HGnLaq
	tNSEv7/2ScZMzbZguITI1pQLK3ekn6AOUQmqpZzDljrruJJuSgV8eso+Qq4XSOeJRHMn+9lVsQJ
	bRhQmLtU8N33+38dIsKfC5cYtWMv/gUywZEGHkugZacC1bl5ii4v0vQ62zo6KuU2oSsUDHRy1Po
	BLuBFlAj2n597hKngbkB9LqpwmS5R6X40fQl9j/nh/ksfgEZAkl5GOQ82ubLiAogLSB8UwltCSY
	n9kvJvQvcFe94fvlDGU5A7SyCT3kOW4ALfjDW4S81QdBJ1lJ+F0Bt67c7WGTs5UZNMhqm/4+ClD
	PhRKtkS1RY1ZjbUTZAOmctXok3iroqDK2K1MT1ZomIPYyqSjW7ig0coqmXfk50gDPw7eU+hhI9q
	96OdEnNfWhQ7Rjzosoud2ntFl9STkG9sEBXLOomk5Y5/vwoM21FMFdLJeUvdXBuOUNvXcls8rbd
	MdbnV1Rv5RwSEXqdtBkOGpeRmYkkcGtkNRynEBYQYgMIsDfxyt771WIvphBvdljZ401wfhMV3tC
	mLQlwokgzf5eNVLqSe/vVk4GjFJ1dmvsCXNs=
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr35917807a91.50.1796095214877;
        Mon, 30 Nov 2026 19:20:14 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdec1168866sm9207255a12.25.2026.11.30.19.20.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 19:20:14 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 03:20:14 +0000
Message-Id: <DN92M6I4LTVS.G22ON77JZ6KQ@gmail.com>
Cc: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Yonghong Song" <yonghong.song@linux.dev>,
 "Jiri Olsa" <jolsa@kernel.org>, "Song Liu" <song@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Stanislav Fomichev" <sdf@fomichev.me>
Subject: Re: [BUG] KASAN: slab-use-after-free in bpf_skc_to_* via fexit on
 sk_common_release
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "MahnurA" <s.mahnur.a@gmail.com>, <bpf@vger.kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261130151212.504961-1-s.mahnur.a@gmail.com>
References: <20261130151212.504961-1-s.mahnur.a@gmail.com>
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

Not a new issue. I guess it's time to close it.
How about something like this:

diff --git a/include/linux/bpf_verifier.h b/include/linux/bpf_verifier.h
index 50b3f8ab9720..5562e5d746e7 100644
--- a/include/linux/bpf_verifier.h
+++ b/include/linux/bpf_verifier.h
@@ -1739,6 +1739,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			    const struct bpf_prog *tgt_prog,
 			    u32 btf_id,
 			    struct bpf_attach_target_info *tgt_info);
+bool bpf_prog_args_freed(const struct bpf_prog *prog);
 int bpf_check_ext_prologue(struct bpf_verifier_log *log,
 			   const struct bpf_prog *tgt_prog, u32 btf_id);
 void bpf_free_kfunc_btf_tab(struct bpf_kfunc_btf_tab *tab);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index f2d2f4fdeca5..0e400d63a994 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7285,6 +7285,40 @@ static bool prog_args_trusted(const struct bpf_prog *prog)
 	}
 }
 
+/* Functions that can free the socket that they take as an argument */
+static const char * const sk_free_funcs[] = {
+	"__sk_free",
+	"__vsock_release",
+	"dgram_close",
+	"l2tp_ip6_close",
+	"l2tp_ip_close",
+	"mctp_sk_close",
+	"pep_sock_close",
+	"ping_close",
+	"pn_sock_close",
+	"raw_close",
+	"rawv6_close",
+	"sctp_close",
+	"sk_common_release",
+	"sk_destruct",
+	"sk_free",
+	"sk_prot_free",
+	"sock_gen_put",
+	"udp_lib_close",
+	"unix_release_sock",
+};
+
+bool bpf_prog_args_freed(const struct bpf_prog *prog)
+{
+	enum bpf_attach_type atype = prog->expected_attach_type;
+
+	if (prog->type != BPF_PROG_TYPE_TRACING || prog->aux->saved_dst_prog_type ||
+	    (atype != BPF_TRACE_FEXIT && atype != BPF_TRACE_FSESSION))
+		return false;
+	return match_string(sk_free_funcs, ARRAY_SIZE(sk_free_funcs),
+			    prog->aux->attach_func_name) >= 0;
+}
+
 int btf_ctx_arg_offset(const struct btf *btf, const struct btf_type *func_proto,
 		       u32 arg_no)
 {
@@ -7680,6 +7714,8 @@ bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 	info->reg_type = PTR_TO_BTF_ID;
 	if (prog_args_trusted(prog))
 		info->reg_type |= PTR_TRUSTED;
+	else if (bpf_prog_args_freed(prog))
+		info->reg_type |= PTR_UNTRUSTED;
 
 	if (btf_param_match_suffix(btf, &args[arg], "__nullable"))
 		info->reg_type |= PTR_MAYBE_NULL;
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index facb0d6d2e8d..ec4dd50d2f1a 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2881,6 +2881,8 @@ static u64 bpf_prog_hook_key(const struct bpf_prog *fp)
 {
 	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && fp->aux->attach_btf_trace)
 		return btf_raw_tp_null_mask(fp);
+	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && bpf_prog_args_freed(fp))
+		return U64_MAX;
 	if (fp->type == BPF_PROG_TYPE_TRACING && fp->expected_attach_type != BPF_TRACE_ITER)
 		return fp->aux->saved_dst_ctx_type;
 	if (fp->type == BPF_PROG_TYPE_TRACING || fp->type == BPF_PROG_TYPE_LSM)

