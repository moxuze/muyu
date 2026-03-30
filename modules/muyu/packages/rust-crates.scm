;;; SPDX-FileCopyrightText: 2026 moxuze <moxuze@hotmail.com>
;;;
;;; SPDX-License-Identifier: GPL-3.0-or-later

(define-module (muyu packages rust-crates)
  #:export (lookup-cargo-inputs)

  ;; Frameworks
  #:use-module ((guix build-system cargo)
                #:select (crate-source
                          define-cargo-inputs))
  #:use-module ((guix gexp)
                #:select (gexp))
  #:use-module ((guix git-download)
                #:select (git-fetch
                          git-file-name
                          git-reference))
  #:use-module ((guix packages)
                #:select (base32
                          origin))
  ;; Packages
  #:use-module ((gnu packages rust-sources)
                #:prefix gnu:package:)
  #:use-module ((muyu packages rust-sources)
                #:prefix package:))

;;;
;;; This file is managed by ‘guix import’.  Do NOT add definitions manually.
;;;

;;;
;;; Rust libraries fetched from crates.io and non-workspace development
;;; snapshots.
;;;

(define qqqq-separator 'begin-of-crates)

(define rust-abi-stable-0.11.3
  (crate-source "abi_stable" "0.11.3"
                "0if428pq8ly97zi6q1842nak977rwxnj17650i8gwpxh7qnm3mk9"))

(define rust-abi-stable-derive-0.11.3
  (crate-source "abi_stable_derive" "0.11.3"
                "16780mmr2hwx8ajcq59nhvq3krv5i8r7mg41x08fx907nil885yp"))

(define rust-abi-stable-shared-0.11.0
  (crate-source "abi_stable_shared" "0.11.0"
                "0qrbmlypvxx3zij1c6w6yykpp5pjcfx9qr2d9lzyc8y1i1vdzddj"))

(define rust-addr2line-0.24.2
  (crate-source "addr2line" "0.24.2"
                "1hd1i57zxgz08j6h5qrhsnm2fi0bcqvsh389fw400xm3arz2ggnz"))

(define rust-addr2line-0.25.1
  (crate-source "addr2line" "0.25.1"
                "0jwb96gv17vdr29hbzi0ha5q6jkpgjyn7rjlg5nis65k41rk0p8v"))

(define rust-adler2-2.0.0
  (crate-source "adler2" "2.0.0"
                "09r6drylvgy8vv8k20lnbvwq8gp09h7smfn6h1rxsy15pgh629si"))

(define rust-adler2-2.0.1
  (crate-source "adler2" "2.0.1"
                "1ymy18s9hs7ya1pjc9864l30wk8p2qfqdi7mhhcc5nfakxbij09j"))

(define rust-aead-0.5.2
  (crate-source "aead" "0.5.2"
                "1c32aviraqag7926xcb9sybdm36v5vh9gnxpn4pxdwjc50zl28ni"))

(define rust-aes-0.8.4
  (crate-source "aes" "0.8.4"
                "1853796anlwp4kqim0s6wm1srl4ib621nm0cl2h3c8klsjkgfsdi"
                #:snippet '(delete-file-recursively "tests")))

(define rust-aes-gcm-0.10.3
  (crate-source "aes-gcm" "0.10.3"
                "1lgaqgg1gh9crg435509lqdhajg1m2vgma6f7fdj1qa2yyh10443"
                #:snippet '(delete-file-recursively "tests")))

(define rust-age-0.11.2
  (crate-source "age" "0.11.2"
                "0jrww5srig0qila8xqd86sa8l2gnk2vslbqg3xpp8nc9cpkhnr5z"
                #:snippet '(delete-file-recursively "tests/testdata/testkit")))

(define rust-age-core-0.11.0
  (crate-source "age-core" "0.11.0"
                "16fgb96fxgjkn81b150a7db01lp177df5v0k162rvjl4r64nmgz2"))

(define rust-ahash-0.7.8
  (crate-source "ahash" "0.7.8"
                "1y9014qsy6gs9xld4ch7a6xi9bpki8vaciawxq4p75d8qvh7f549"))

(define rust-ahash-0.8.12
  (crate-source "ahash" "0.8.12"
                "0xbsp9rlm5ki017c0w6ay8kjwinwm8knjncci95mii30rmwz25as"))

(define rust-aho-corasick-1.1.3
  (crate-source "aho-corasick" "1.1.3"
                "05mrpkvdgp5d20y2p989f187ry9diliijgwrs254fs9s1m1x6q4f"))

(define rust-aho-corasick-1.1.4
  (crate-source "aho-corasick" "1.1.4"
                "00a32wb2h07im3skkikc495jvncf62jl6s96vwc7bhi70h9imlyx"))

(define rust-aligned-0.4.3
  (crate-source "aligned" "0.4.3"
                "1186lhb3gb4x6spzw7ff0zcraa8cr9zqk4ldpm5g1vb2ijc0higf"))

(define rust-aligned-vec-0.6.4
  (crate-source "aligned-vec" "0.6.4"
                "16vnf78hvfix5cwzd5xs5a2g6afmgb4h7n6yfsc36bv0r22072fw"))

(define rust-alloca-0.4.0
  (crate-source "alloca" "0.4.0"
                "1x6p4387rz6j7h342kp3b7bgvqzyl9mibf959pkfk9xflrgd19z5"))

(define rust-allocator-api2-0.2.18
  (crate-source "allocator-api2" "0.2.18"
                "0kr6lfnxvnj164j1x38g97qjlhb7akppqzvgfs0697140ixbav2w"))

(define rust-allocator-api2-0.2.21
  (crate-source "allocator-api2" "0.2.21"
                "08zrzs022xwndihvzdn78yqarv2b9696y67i6h78nla3ww87jgb8"))

(define rust-ambient-id-0.0.10
  (crate-source "ambient-id" "0.0.10"
                "0z5idh2h94naqylgica1skn6xpnadnqhg4z4n0ss4m6am3q204z6"))

(define rust-ambient-id-0.0.5
  (crate-source "ambient-id" "0.0.5"
                "1anwzkq7hyzzm9qc4jzw1ybaaqkfn6ydjkqlrgx5w110m3x64pm5"))

(define rust-android-system-properties-0.1.5
  (crate-source "android_system_properties" "0.1.5"
                "04b3wrz12837j7mdczqd95b732gw5q7q66cv4yn4646lvccp57l1"))

(define rust-android-tzdata-0.1.1
  (crate-source "android-tzdata" "0.1.1"
                "1w7ynjxrfs97xg3qlcdns4kgfpwcdv824g611fq32cag4cdr96g9"))

(define rust-anes-0.1.6
  (crate-source "anes" "0.1.6"
                "16bj1ww1xkwzbckk32j2pnbn5vk6wgsl3q4p3j9551xbcarwnijb"))

(define rust-ansi-colours-1.2.3
  (crate-source "ansi_colours" "1.2.3"
                "1zimwh84gs1r0g0chy6x5lm9v0ksxxlzwy8nyj80f6cq08zc9vhl"))

(define rust-ansi-str-0.9.0
  (crate-source "ansi-str" "0.9.0"
                "03c9j3870slj40lkdkrpav2p4kig2f1g6x42n8267x397d2y2386"))

(define rust-ansi-to-tui-8.0.1
  (crate-source "ansi-to-tui" "8.0.1"
                "1zb5vjm2fj3yvnylkjjp29y9k4fhnbhqa2lgylmh93wmknxnc8z4"))

(define rust-ansitok-0.3.0
  (crate-source "ansitok" "0.3.0"
                "1vjrlvmwrq5v72rcmfqhdyspvabcz5mx531am7q6071gikmara60"))

(define rust-anstream-0.6.15
  (crate-source "anstream" "0.6.15"
                "09nm4qj34kiwgzczdvj14x7hgsb235g4sqsay3xsz7zqn4d5rqb4"))

(define rust-anstream-0.6.18
  (crate-source "anstream" "0.6.18"
                "16sjk4x3ns2c3ya1x28a44kh6p47c7vhk27251i015hik1lm7k4a"))

(define rust-anstream-0.6.21
  (crate-source "anstream" "0.6.21"
                "0jjgixms4qjj58dzr846h2s29p8w7ynwr9b9x6246m1pwy0v5ma3"))

(define rust-anstyle-1.0.10
  (crate-source "anstyle" "1.0.10"
                "1yai2vppmd7zlvlrp9grwll60knrmscalf8l2qpfz8b7y5lkpk2m"))

(define rust-anstyle-1.0.11
  (crate-source "anstyle" "1.0.11"
                "1gbbzi0zbgff405q14v8hhpi1kz2drzl9a75r3qhks47lindjbl6"))

(define rust-anstyle-1.0.13
  (crate-source "anstyle" "1.0.13"
                "0y2ynjqajpny6q0amvfzzgw0gfw3l47z85km4gvx87vg02lcr4ji"))

(define rust-anstyle-1.0.8
  (crate-source "anstyle" "1.0.8"
                "1cfmkza63xpn1kkz844mgjwm9miaiz4jkyczmwxzivcsypk1vv0v"))

(define rust-anstyle-parse-0.2.5
  (crate-source "anstyle-parse" "0.2.5"
                "1jy12rvgbldflnb2x7mcww9dcffw1mx22nyv6p3n7d62h0gdwizb"))

(define rust-anstyle-parse-0.2.6
  (crate-source "anstyle-parse" "0.2.6"
                "1acqayy22fwzsrvr6n0lz6a4zvjjcvgr5sm941m7m0b2fr81cb9v"))

(define rust-anstyle-parse-0.2.7
  (crate-source "anstyle-parse" "0.2.7"
                "1hhmkkfr95d462b3zf6yl2vfzdqfy5726ya572wwg8ha9y148xjf"))

(define rust-anstyle-query-1.1.1
  (crate-source "anstyle-query" "1.1.1"
                "0aj22iy4pzk6mz745sfrm1ym14r0y892jhcrbs8nkj7nqx9gqdkd"))

(define rust-anstyle-query-1.1.2
  (crate-source "anstyle-query" "1.1.2"
                "036nm3lkyk43xbps1yql3583fp4hg3b1600is7mcyxs1gzrpm53r"))

(define rust-anstyle-query-1.1.3
  (crate-source "anstyle-query" "1.1.3"
                "1sgs2hq54wayrmpvy784ww2ccv9f8yhhpasv12z872bx0jvdx2vc"))

(define rust-anstyle-query-1.1.5
  (crate-source "anstyle-query" "1.1.5"
                "1p6shfpnbghs6jsa0vnqd8bb8gd7pjd0jr7w0j8jikakzmr8zi20"))

(define rust-anstyle-wincon-3.0.11
  (crate-source "anstyle-wincon" "3.0.11"
                "0zblannm70sk3xny337mz7c6d8q8i24vhbqi42ld8v7q1wjnl7i9"))

(define rust-anstyle-wincon-3.0.4
  (crate-source "anstyle-wincon" "3.0.4"
                "1y2pkvsrdxbcwircahb4wimans2pzmwwxad7ikdhj5lpdqdlxxsv"))

(define rust-anstyle-wincon-3.0.7
  (crate-source "anstyle-wincon" "3.0.7"
                "0kmf0fq4c8yribdpdpylzz1zccpy84hizmcsac3wrac1f7kk8dfa"))

(define rust-anstyle-wincon-3.0.9
  (crate-source "anstyle-wincon" "3.0.9"
                "10n8mcgr89risdf35i73zc67aaa392bhggwzqlri1fv79297ags0"))

(define rust-anyhow-1.0.100
  (crate-source "anyhow" "1.0.100"
                "0qbfmw4hhv2ampza1csyvf1jqjs2dgrj29cv3h3sh623c6qvcgm2"))

(define rust-anyhow-1.0.101
  (crate-source "anyhow" "1.0.101"
                "1skmg90fnjnlgs3vl7bksw7036d3rqwqj20n2fxd2ppg67p0y3jz"))

(define rust-anyhow-1.0.102
  (crate-source "anyhow" "1.0.102"
                "0b447dra1v12z474c6z4jmicdmc5yxz5bakympdnij44ckw2s83z"))

(define rust-anyhow-1.0.89
  (crate-source "anyhow" "1.0.89"
                "1xh1vg89n56h6nqikcmgbpmkixjds33492klrp9m96xrbmhgizc6"))

(define rust-anyhow-1.0.95
  (crate-source "anyhow" "1.0.95"
                "010vd1ki8w84dzgx6c81sc8qm9n02fxic1gkpv52zp4nwrn0kb1l"))

(define rust-anymap3-1.0.1
  (crate-source "anymap3" "1.0.1"
                "098sq72d34i4zgml3l2x889sc29h8kfs06n5wamaczc1kqh3610p"))

(define rust-approx-0.5.1
  (crate-source "approx" "0.5.1"
                "1ilpv3dgd58rasslss0labarq7jawxmivk17wsh8wmkdm3q15cfa"))

(define rust-ar-archive-writer-0.2.0
  (crate-source "ar_archive_writer" "0.2.0"
                "16ikh370y20xivq73hjzq9dz6zw4pysnkkx0mpbykrbg9f4nkhph"))

(define rust-arbitrary-1.3.2
  (crate-source "arbitrary" "1.3.2"
                "0471f0c4f1bgibhyhf8vnapkp158h1nkrzx0wnq97jwd9n0jcnkx"))

(define rust-arbitrary-1.4.1
  (crate-source "arbitrary" "1.4.1"
                "08zj2yanll5s5gsbmvgwvbq39iqzy3nia3yx3db3zwba08yhpqnx"))

(define rust-arbitrary-1.4.2
  (crate-source "arbitrary" "1.4.2"
                "1wcbi4x7i3lzcrkjda4810nqv03lpmvfhb0a85xrq1mbqjikdl63"))

(define rust-arborium-2.13.0
  (crate-source "arborium" "2.13.0"
                "0w489i3ajrrvmpdw4mlxapz279hwyf5sf829sghknpks0dv6hzic"))

(define rust-arborium-highlight-2.13.0
  (crate-source "arborium-highlight" "2.13.0"
                "0n8lgdncaqjrskvynqwg3z3q3r63bcqgnvj2gvq856v276qp3qy7"))

(define rust-arborium-sysroot-2.13.0
  (crate-source "arborium-sysroot" "2.13.0"
                "1j9chnd18m8jr4a17019sjg7yn58sja1x374bns1mr49x95n5sac"))

(define rust-arborium-theme-2.13.0
  (crate-source "arborium-theme" "2.13.0"
                "05j9wwl2v4kqxby3vlra9j3im5mpvf4w8p51gqy3f8c01c42xz4q"))

(define rust-arborium-toml-2.13.0
  (crate-source "arborium-toml" "2.13.0"
                "1306i5k61skdrdmwksd2wbrla7lazr7sxd4m8kxnmaa0ql1pilpr"))

(define rust-arborium-tree-sitter-2.13.0
  (crate-source "arborium-tree-sitter" "2.13.0"
                "1gxj2hh1g5pypszx50pc4am2bq9qxh3q3s0ba1a3iwygi7dljnag"))

(define rust-arc-swap-1.8.1
  (crate-source "arc-swap" "1.8.1"
                "0wqfhlaljb6y6w1cb92hikf2rlrch7p02ld2p38j93xc0fd5zvcx"))

(define rust-arc-swap-1.8.2
  (crate-source "arc-swap" "1.8.2"
                "19aas8y3kz0v6jr6yijvw6cad9grpl3lw1a25k0cws2m2iy69wzr"))

(define rust-archspec-0.1.3
  (crate-source "archspec" "0.1.3"
                "1is6yjyk38hlijhp8yyk3xq3dgg5aass7rms5h6s2mjgrzcprdlx"))

(define rust-arcstr-1.2.0
  (crate-source "arcstr" "1.2.0"
                "0vbyslhqr5fh84w5dd2hqck5y5r154p771wqddfah0bpplyqr483"))

(define rust-arg-enum-proc-macro-0.3.4
  (crate-source "arg_enum_proc_macro" "0.3.4"
                "1sjdfd5a8j6r99cf0bpqrd6b160x9vz97y5rysycsjda358jms8a"))

(define rust-argon2-0.5.3
  (crate-source "argon2" "0.5.3"
                "0wn0kk97k49wxidfigmz1pdqmygqzi4h6w72ib7cpq765s4i0diw"))

(define rust-argparse-0.2.2
  (crate-source "argparse" "0.2.2"
                "0iqy2jkifwq0azrrh26qjssp7sknjylycq35jkalzb744xcbz3iz"))

(define rust-arraydeque-0.5.1
  (crate-source "arraydeque" "0.5.1"
                "0dn2xdfg3rkiqsh8a6achnmvf5nf11xk33xgjzpksliab4yjx43x"))

(define rust-arrayref-0.3.9
  (crate-source "arrayref" "0.3.9"
                "1jzyp0nvp10dmahaq9a2rnxqdd5wxgbvp8xaibps3zai8c9fi8kn"))

(define rust-arrayvec-0.5.2
  (crate-source "arrayvec" "0.5.2"
                "12q6hn01x5435bprwlb7w9m7817dyfq55yrl4psygr78bp32zdi3"))

(define rust-arrayvec-0.7.6
  (crate-source "arrayvec" "0.7.6"
                "0l1fz4ccgv6pm609rif37sl5nv5k6lbzi7kkppgzqzh1vwix20kw"))

(define rust-as-derive-utils-0.11.0
  (crate-source "as_derive_utils" "0.11.0"
                "1i2kwzxdhydicj9bqscz5w73nmx612yi3ha137qlr900b5j9cg7z"))

(define rust-as-slice-0.2.1
  (crate-source "as-slice" "0.2.1"
                "05j52y1ws8kir5zjxnl48ann0if79sb56p9nm76hvma01r7nnssi"))

(define rust-asn1-rs-0.7.1
  (crate-source "asn1-rs" "0.7.1"
                "0q0ydbjh2cawwic3r9rfk6lyas2qnj6f2aiic5nw5f1bi2b4lqjn"))

(define rust-asn1-rs-derive-0.6.0
  (crate-source "asn1-rs-derive" "0.6.0"
                "0b7fpyjs2kyb2i922br5mbg8rml46rihr8qmcpdyj2a93sdy829i"))

(define rust-asn1-rs-impl-0.2.0
  (crate-source "asn1-rs-impl" "0.2.0"
                "1xv56m0wrwix4av3w86sih1nsa5g1dgfz135lz1qdznn5h60a63v"))

(define rust-assert-cmd-2.0.17
  (crate-source "assert_cmd" "2.0.17"
                "0rhb6b0w23pbqcj1mkgdv8j3g9602d4jjmg45ql022lpnaj8klrb"))

(define rust-assert-fs-1.1.3
  (crate-source "assert_fs" "1.1.3"
                "1a97vn1dcr2szr7552dqzhnfdbdrg30abrz5zvy8cs2i3z5zclm6"))

(define rust-assert-json-diff-2.0.2
  (crate-source "assert-json-diff" "2.0.2"
                "04mg3w0rh3schpla51l18362hsirl23q93aisws2irrj32wg5r27"))

(define rust-assert-matches-1.5.0
  (crate-source "assert_matches" "1.5.0"
                "1a9b3p9vy0msylyr2022sk5flid37ini1dxji5l3vwxsvw4xcd4v"))

(define rust-astral-async-zip-0.0.17
  (crate-source "astral_async_zip" "0.0.17"
                "1fhqcm3fryhvapg59p65d09p0m155crys18fiz62hn08wrhsfwmb"
                #:snippet '(for-each delete-file-recursively
                                     '("src/tests" "tests"))))

(define rust-astral-tokio-tar-0.5.6
  (crate-source "astral-tokio-tar" "0.5.6"
                "1rdvgsxmpb7acg8591437hwddcydgm6fgjz2w511x6vnq439l5zc"
                #:snippet '(delete-file-recursively "tests")))

(define rust-async-backtrace-0.2.7
  (crate-source "async-backtrace" "0.2.7"
                "165i3gdc3aasgbajnifx1wkj597dacx1wp0r7yhjfv94b0akkjsd"))

(define rust-async-backtrace-attributes-0.2.7
  (crate-source "async-backtrace-attributes" "0.2.7"
                "1my3av4hb92cg9p4iv7pa98c0ywjfmsrjw835930dpca8c6vmyxg"))

(define rust-async-broadcast-0.7.2
  (crate-source "async-broadcast" "0.7.2"
                "0ckmqcwyqwbl2cijk1y4r0vy60i89gqc86ijrxzz5f2m4yjqfnj3"))

(define rust-async-channel-1.9.0
  (crate-source "async-channel" "1.9.0"
                "0dbdlkzlncbibd3ij6y6jmvjd0cmdn48ydcfdpfhw09njd93r5c1"))

(define rust-async-channel-2.5.0
  (crate-source "async-channel" "2.5.0"
                "1ljq24ig8lgs2555myrrjighycpx2mbjgrm3q7lpa6rdsmnxjklj"))

(define rust-async-compression-0.4.19
  (crate-source "async-compression" "0.4.19"
                "0g006fvpri6drd0k8ds144gg9yxzm9xi14hwcr90yn3kjrm5wmq6"
                #:snippet '(delete-file-recursively "tests")))

(define rust-async-compression-0.4.37
  (crate-source "async-compression" "0.4.37"
                "0h3fawp8pxz2sa01v5y0hi506jyjyscig8y05cip8d2m3acly3ni"
                #:snippet '(delete-file-recursively "tests")))

(define rust-async-executor-1.14.0
  (crate-source "async-executor" "1.14.0"
                "0al1rmxjy7p7r6h50z698q5lwssqs5a2vzmqbazm1z2sv1rgjsy9"))

(define rust-async-fd-lock-0.2.0
  (crate-source "async-fd-lock" "0.2.0"
                "1kycjgllkhcl5wf21k1k2ha2sjlpa4qcpn9lg1pmy5k2f1ykfsbm"))

(define rust-async-ffi-0.5.0
  (crate-source "async-ffi" "0.5.0"
                "0l0s134bsiwwr5f7ifh0ygvh219zjmy7dbsidramlzpgzv023ppl"))

(define rust-async-fs-2.2.0
  (crate-source "async-fs" "2.2.0"
                "1iclw9970mh4ndb0bd68a6901kqy81rf9yypvf78pvaavy0scd40"))

(define rust-async-http-range-reader-0.9.1
  (crate-source "async_http_range_reader" "0.9.1"
                "15s16da73xw2vl8z3iyh1y01na6dijzwmmzm0qz98gwy4q07qlrb"))

(define rust-async-io-2.6.0
  (crate-source "async-io" "2.6.0"
                "1z16s18bm4jxlmp6rif38mvn55442yd3wjvdfhvx4hkgxf7qlss5"))

(define rust-async-lock-3.4.2
  (crate-source "async-lock" "3.4.2"
                "04c3xrrdrfrvh9v0ajxrangpy38qi76qq268zslphnxxjqjpy3r9"))

(define rust-async-once-cell-0.5.4
  (crate-source "async-once-cell" "0.5.4"
                "0np3zj2yvk20ha4rk7sf8s0rngywhcykl1zgyb36flkq4qvzi222"))

(define rust-async-priority-channel-0.2.0
  (crate-source "async-priority-channel" "0.2.0"
                "0n4pk6dgx0w3i43dsjgfn8f3wzdrhv3kvi65c3vk246k8ks9dpmc"))

(define rust-async-process-2.5.0
  (crate-source "async-process" "2.5.0"
                "0xfswxmng6835hjlfhv7k0jrfp7czqxpfj6y2s5dsp05q0g94l7w"))

(define rust-async-recursion-1.1.1
  (crate-source "async-recursion" "1.1.1"
                "04ac4zh8qz2xjc79lmfi4jlqj5f92xjvfaqvbzwkizyqd4pl4hrv"))

(define rust-async-signal-0.2.13
  (crate-source "async-signal" "0.2.13"
                "0k66mpb3xp86hj4vxs7w40v7qz2jfbblrm9ddc5mglwwynxp1h23"))

(define rust-async-spooled-tempfile-0.1.0
  (crate-source "async-spooled-tempfile" "0.1.0"
                "1xd5ra7x27c61vk0bgsrnjqpm1v0zxd7xmbhlhxc5kxy3n5cbnax"))

(define rust-async-task-4.7.1
  (crate-source "async-task" "4.7.1"
                "1pp3avr4ri2nbh7s6y9ws0397nkx1zymmcr14sq761ljarh3axcb"))

(define rust-async-trait-0.1.83
  (crate-source "async-trait" "0.1.83"
                "1p8q8gm4fv2fdka8hwy2w3f8df7p5inixqi7rlmbnky3wmysw73j"))

(define rust-async-trait-0.1.89
  (crate-source "async-trait" "0.1.89"
                "1fsxxmz3rzx1prn1h3rs7kyjhkap60i7xvi0ldapkvbb14nssdch"))

(define rust-async-zip-0.0.17.285e487
  (origin
    (method git-fetch)
    (uri
     (git-reference
       (url "https://github.com/astral-sh/rs-async-zip")
       (commit "285e48742b74ab109887d62e1ae79e7c15fd4878")))
    (file-name (git-file-name "rust-async-zip" "0.0.17.285e487"))
    (sha256 (base32 "0qrpjv7zj8hs6llai3zw6nphrjw0bfcckrlqmyp24hy45fn74jl2"))
    (modules '((guix build utils)))
    (snippet '(for-each delete-file-recursively '("src/tests" "tests")))))

(define rust-atomic-0.6.1
  (crate-source "atomic" "0.6.1"
                "0h43ljcgbl6vk62hs6yk7zg7qn3myzvpw8k7isb9nzhkbdvvz758"))

(define rust-atomic-waker-1.1.2
  (crate-source "atomic-waker" "1.1.2"
                "1h5av1lw56m0jf0fd3bchxq8a30xv0b4wv8s4zkp4s0i7mfvs18m"))

(define rust-auto-impl-1.3.0
  (crate-source "auto_impl" "1.3.0"
                "1rzysfb0zpwsi2lg043fj596xj2a4xir2lc0fd17im64vc5vgp7z"))

(define rust-autocfg-0.1.8
  (crate-source "autocfg" "0.1.8"
                "0y4vw4l4izdxq1v0rrhvmlbqvalrqrmk60v1z0dqlgnlbzkl7phd"))

(define rust-autocfg-1.4.0
  (crate-source "autocfg" "1.4.0"
                "09lz3by90d2hphbq56znag9v87gfpd9gb8nr82hll8z6x2nhprdc"))

(define rust-autocfg-1.5.0
  (crate-source "autocfg" "1.5.0"
                "1s77f98id9l4af4alklmzq46f21c980v13z2r1pcxx6bqgw0d1n0"))

(define rust-av-scenechange-0.14.1
  (crate-source "av-scenechange" "0.14.1"
                "1543y7riwcy4mmsgcalxcm3bnb41hvwiqiz774nbj68fq9vischg"))

(define rust-av1-grain-0.2.5
  (crate-source "av1-grain" "0.2.5"
                "1y3p43i5xncbny0pfh8kw09am3l3mgyg82ln65r3f434443xpzcc"))

(define rust-avif-serialize-0.8.6
  (crate-source "avif-serialize" "0.8.6"
                "0gx2yqlh0j5063vk70hv0f1yq40lm6kvc45qx2gm3x1iz30gpj27"))

(define rust-avif-serialize-0.8.8
  (crate-source "avif-serialize" "0.8.8"
                "0gd5hr9vd2rkf9gn60f39rham6lzn8a4cdy0p57ihrxx0zq84l1p"))

(define rust-aws-config-1.8.12
  (crate-source "aws-config" "1.8.12"
                "1r9mfnw9pkmj0znlwhppz7yd5sfjkx5rwmkbizaz6yw1jrliwmwn"))

(define rust-aws-config-1.8.13
  (crate-source "aws-config" "1.8.13"
                "1dgicmdr87fkgg3pinnn288vch0dd1q4l837ik6ayzy7ncf5hmn4"))

(define rust-aws-credential-types-1.2.11
  (crate-source "aws-credential-types" "1.2.11"
                "1qzycy6hgl6z2hg882niwbcfr0ly15d5bbc0ch9mvcc16rw65lrw"))

(define rust-aws-lc-fips-sys-0.13.11
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-fips-sys" "0.13.11"
                "0lvz7jvl7m2azaslw33g25nv0sbkjzi5xb7j16gmpw9dgvhahvnz"))

(define rust-aws-lc-rs-1.15.4
  (crate-source "aws-lc-rs" "1.15.4"
                "0mnjgaxq63ysafpw9ixq9h2ybfswrpg5lbfck43id33ax50n2yvv"))

(define rust-aws-lc-rs-1.16.1
  (crate-source "aws-lc-rs" "1.16.1"
                "1gzlb3c82vv3b9adi15kqpk8wps699rjssc3ijkc42pidl0grgwl"))

(define rust-aws-lc-rs-1.16.2
  (crate-source "aws-lc-rs" "1.16.2"
                "1z6i8qs0xjnzvslxnkhvywzzwfkafb1s4nrpg3f2k1nii4i92m50"))

(define rust-aws-lc-sys-0.37.1
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-sys" "0.37.1"
                "0j85hjk6jh1cfgqnj9fw61zmm3hiqara5dqx264149lh80hzx4mh"
                #:snippet '(delete-file-recursively "builder/prebuilt-nasm")))

(define rust-aws-lc-sys-0.38.0
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-sys" "0.38.0"
                "0bkqm9adn7f8c8hd3dnp16cgh39cgjckfzqs55ymmfw9xmlfa8a3"
                #:snippet '(delete-file-recursively "builder/prebuilt-nasm")))

(define rust-aws-lc-sys-0.39.0
  ;; TODO: Unbundle aws-lc.
  (crate-source "aws-lc-sys" "0.39.0"
                "02jga4605vwqcxzd4k3ikd01x27k4gqwd8hh2rs7qm2w9hmfb9qz"
                #:snippet '(delete-file-recursively "builder/prebuilt-nasm")))

(define rust-aws-runtime-1.5.18
  (crate-source "aws-runtime" "1.5.18"
                "0mx5rvx7fdd44v2mpdmcybjjf80f9l322dpbb2b6qgk1rqksp7cm"))

(define rust-aws-runtime-1.6.0
  (crate-source "aws-runtime" "1.6.0"
                "1xa3xda0k0f63vnbb2cj97gin39l4nlr5wx4w4fa3d1cg7fc4df6"))

(define rust-aws-sdk-s3-1.119.0
  (crate-source "aws-sdk-s3" "1.119.0"
                "0770sbxkc397j1wapqsy05196pyvjj2cnjl6w7gh5ya473fgsr8x"))

(define rust-aws-sdk-s3-1.121.0
  (crate-source "aws-sdk-s3" "1.121.0"
                "173xdqw446k5b8n5wx2f89d5fdlyrxlh8l5r94g8my41nql8g531"))

(define rust-aws-sdk-signin-1.4.0
  (crate-source "aws-sdk-signin" "1.4.0"
                "11v0wbxj19wmb21bhy1yhbc1rxmaj7x28azmcbjb2f6xgfi6gff9"))

(define rust-aws-sdk-sso-1.93.0
  (crate-source "aws-sdk-sso" "1.93.0"
                "1826j4v8yv9hfmzgg1hbd4vim8g0d5bfiqy3zzqi22pw6fxkijwx"))

(define rust-aws-sdk-ssooidc-1.95.0
  (crate-source "aws-sdk-ssooidc" "1.95.0"
                "02ddrbiix7cj3crb719in6nlpc7xz2qas7fzacgvxlbvxbxqznia"))

(define rust-aws-sdk-sts-1.96.0
  (crate-source "aws-sdk-sts" "1.96.0"
                "0v5mhg3inlq3lv69cwly6d05a5nsspxpgkcr01mdn93mkh19lzim"))

(define rust-aws-sdk-sts-1.97.0
  (crate-source "aws-sdk-sts" "1.97.0"
                "1bgw18xqdgfdls3m3qylpbswjy286rf1zqhkxparaw3pvk53qi76"))

(define rust-aws-sigv4-1.3.7
  (crate-source "aws-sigv4" "1.3.7"
                "0z5yh2h6ym51xkcydnxg3j5axzibwa42jwwx47zyirz8qkhj7rb9"))

(define rust-aws-sigv4-1.3.8
  (crate-source "aws-sigv4" "1.3.8"
                "169z0zcw8mgay7jswg6fdnb9yn8zayj4i3871jpdm4kvc0y9z97g"))

(define rust-aws-smithy-async-1.2.11
  (crate-source "aws-smithy-async" "1.2.11"
                "0v4ci8v8g5kn2xwvb6myk837vn2irihhj1y1gy0cn64xjzdw7vjj"))

(define rust-aws-smithy-checksums-0.63.12
  (crate-source "aws-smithy-checksums" "0.63.12"
                "1bi4b2sfj2jcj3mkhs9sw5hc5bg0z6hqmrggczclkmj39c44lac7"))

(define rust-aws-smithy-checksums-0.63.13
  (crate-source "aws-smithy-checksums" "0.63.13"
                "0x3fbi56zsqhif5hx7sriwy8mhn5nswypicdvzswdg6bf28lndr3"))

(define rust-aws-smithy-eventstream-0.60.18
  (crate-source "aws-smithy-eventstream" "0.60.18"
                "12656dmp3vmkvyjk6lqvdg9rz74ns7b1cipyc1pwc4rv98swgf9m"
                #:snippet '(delete-file-recursively "test_data")))

(define rust-aws-smithy-http-0.62.6
  (crate-source "aws-smithy-http" "0.62.6"
                "12y8d7a5ii6rkw63m94r53969i1hivr1fg10z1r26xcmj8342qc2"))

(define rust-aws-smithy-http-0.63.3
  (crate-source "aws-smithy-http" "0.63.3"
                "1z4picggdal5s3cbsa8kxsvz7f2whlqf02i13fjzz50hlgr6f3k3"))

(define rust-aws-smithy-http-client-1.1.9
  (crate-source "aws-smithy-http-client" "1.1.9"
                "09bmpv5aaaxlahl9x83b529fmq3wxlai5b1izlhan37z96zhmyqj"))

(define rust-aws-smithy-json-0.61.9
  (crate-source "aws-smithy-json" "0.61.9"
                "0lb55yq5ph1c8zrws8ix6nqcpn85ipvpc54qill9bb1ivc9i5yj9"))

(define rust-aws-smithy-json-0.62.3
  (crate-source "aws-smithy-json" "0.62.3"
                "0ygr68larysb4av9058nvxzg4yzpr8p7npv40i0yjbnn12i6mf9w"))

(define rust-aws-smithy-observability-0.2.4
  (crate-source "aws-smithy-observability" "0.2.4"
                "078a8hwh23s0ar3hr8w0jzfl3p5v9kmm7x9w1c422in9zd1nb960"))

(define rust-aws-smithy-query-0.60.13
  (crate-source "aws-smithy-query" "0.60.13"
                "1w7zws28l3k3d338lfaz1ddxrhrwmxyrqgk4acaxhnrsdzdvvsqc"))

(define rust-aws-smithy-runtime-1.10.0
  (crate-source "aws-smithy-runtime" "1.10.0"
                "1vil462y8a5ppwz5hqqz58z87d6m8nyc6qdjgvbs09q19z0qgpzk"))

(define rust-aws-smithy-runtime-api-1.11.3
  (crate-source "aws-smithy-runtime-api" "1.11.3"
                "05ip5gxr6fhgz1wnn52659yvk1qgrik3hkbm5b775fzfyx92r5a9"))

(define rust-aws-smithy-types-1.4.3
  (crate-source "aws-smithy-types" "1.4.3"
                "0cqw6fmqbvkc6dgxqmr3ng1zi6n7ahbdbydllkmxvc7aiq22cfiv"))

(define rust-aws-smithy-xml-0.60.13
  (crate-source "aws-smithy-xml" "0.60.13"
                "0mzansi1qwwhx91zg2fhid8a6lmw8lmyfcah0vvjpx1g89qgdchi"))

(define rust-aws-types-1.3.11
  (crate-source "aws-types" "1.3.11"
                "0r418a7ip7gm3rihr16ccp9visiy0dd6h9f0lcrgqyyxs8khd60x"))

(define rust-axoasset-1.3.0
  (crate-source "axoasset" "1.3.0"
                "18j4587mzmsr2zbdk6556d19nlnp0frnjgzl887qr48vsz2vdcsn"
                #:snippet '(delete-file-recursively "tests")))

(define rust-axoprocess-0.2.1
  (crate-source "axoprocess" "0.2.1"
                "06syx48krg47sjjxll2lb45r09hpx7b3riiphlvr2bn0lsc4fjwa"))

(define rust-axotag-0.3.0
  (crate-source "axotag" "0.3.0"
                "0svyd9f2nmsg3fdgb7brnna6zrcq1djvadl403lp5k64zchk34nw"))

(define rust-axoupdater-0.9.1
  (crate-source "axoupdater" "0.9.1"
                "10p9ynd4gpkj3x4arc2an9aap8bkzvrk9f067178y2fz4qcjlj6w"))

(define rust-axum-0.6.20
  (crate-source "axum" "0.6.20"
                "1gynqkg3dcy1zd7il69h8a3zax86v6qq5zpawqyn87mr6979x0iv"))

(define rust-axum-0.8.8
  (crate-source "axum" "0.8.8"
                "1f4p0m04mgwpn8b40i9r5mgqxk6w11sv4yri6xfqk305nhyayllb"))

(define rust-axum-core-0.3.4
  (crate-source "axum-core" "0.3.4"
                "0b1d9nkqb8znaba4qqzxzc968qwj4ybn4vgpyz9lz4a7l9vsb7vm"))

(define rust-axum-core-0.5.6
  (crate-source "axum-core" "0.5.6"
                "1lcjhxysnbc64rh21ag9m9fpiryd1iwcdh9mwxz1yadiswqqziq8"))

(define rust-backon-1.5.2
  (crate-source "backon" "1.5.2"
                "139s5dfvlxycp8xmb21aack9sc8zg2lafax0m76wxyqlhxhpf8jr"))

(define rust-backon-1.6.0
  (crate-source "backon" "1.6.0"
                "1vzphngmym91xh29x7px6vw1xgcv5vjzw86b9zy6ddkm329hxyyg"))

(define rust-backtrace-0.3.74
  (crate-source "backtrace" "0.3.74"
                "06pfif7nwx66qf2zaanc2fcq7m64i91ki9imw9xd3bnz5hrwp0ld"))

(define rust-backtrace-0.3.75
  (crate-source "backtrace" "0.3.75"
                "00hhizz29mvd7cdqyz5wrj98vqkihgcxmv2vl7z0d0f53qrac1k8"))

(define rust-backtrace-0.3.76
  (crate-source "backtrace" "0.3.76"
                "1mibx75x4jf6wz7qjifynld3hpw3vq6sy3d3c9y5s88sg59ihlxv"))

(define rust-backtrace-ext-0.2.1
  (crate-source "backtrace-ext" "0.2.1"
                "0l4xacjnx4jrn9k14xbs2swks018mviq03sp7c1gn62apviywysk"))

(define rust-base16ct-0.1.1
  (crate-source "base16ct" "0.1.1"
                "1klccxr7igf73wpi0x3asjd8n0xjg0v6a7vxgvfk5ybvgh1hd6il"))

(define rust-base16ct-0.2.0
  (crate-source "base16ct" "0.2.0"
                "1kylrjhdzk7qpknrvlphw8ywdnvvg39dizw9622w3wk5xba04zsc"))

(define rust-base16ct-1.0.0
  (crate-source "base16ct" "1.0.0"
                "1xi6jy6y08hbxfy14pxjlxcggl9kfsvsn3jbyyk7lii4ss878c7x"))

(define rust-base64-0.13.1
  (crate-source "base64" "0.13.1"
                "1s494mqmzjb766fy1kqlccgfg2sdcjb6hzbvzqv2jw65fdi5h6wy"))

(define rust-base64-0.21.7
  (crate-source "base64" "0.21.7"
                "0rw52yvsk75kar9wgqfwgb414kvil1gn7mqkrhn9zf1537mpsacx"))

(define rust-base64-0.22.1
  (crate-source "base64" "0.22.1"
                "1imqzgh7bxcikp5vx3shqvw9j09g9ly0xr0jma0q66i52r7jbcvj"))

(define rust-base64-simd-0.8.0
  (crate-source "base64-simd" "0.8.0"
                "15cihnjqpxy0h7llpk816czyp5z613yrvsivw9i8f5vkivkvp6ik"))

(define rust-base64ct-1.8.3
  (crate-source "base64ct" "1.8.3"
                "01nyyyx84bhwrcc168hn47d8gvz2pzpv3y3lmck7mq4hw5vh3x9a"))

(define rust-basic-toml-0.1.10
  (crate-source "basic-toml" "0.1.10"
                "12hp59jl28kk229q4sqx6v4fc9p66v8i2byi0vlc9922h9g6fqms"))

(define rust-bcrypt-pbkdf-0.10.0
  (crate-source "bcrypt-pbkdf" "0.10.0"
                "18pjhsy3m2v0silsp4mjzz8i92zrpqxk9b059zrnk1w8zvhw5ska"))

(define rust-bech32-0.9.1
  (crate-source "bech32" "0.9.1"
                "0igl565rfpxwbh0g36cb7469sjkiap8yd21kcr0ppi2jfbwr6syq"))

(define rust-beef-0.5.2
  (crate-source "beef" "0.5.2"
                "1c95lbnhld96iwwbyh5kzykbpysq0fnjfhwxa1mhap5qxgrl30is"))

(define rust-better-panic-0.3.0
  (crate-source "better-panic" "0.3.0"
                "0djh7qs39z0mbkzxs4nrc9ngnyjpsxq67lqfv75q91i63b8y3abg"))

(define rust-bigdecimal-0.4.10
  (crate-source "bigdecimal" "0.4.10"
                "159nc0bs6bbzxrpfxbnn83ccyzq8bc2ia40zd22ssfjvavqnfs2d"))

(define rust-bincode-1.3.3
  (crate-source "bincode" "1.3.3"
                "1bfw3mnwzx5g1465kiqllp5n4r10qrqy88kdlp3jfwnq2ya5xx5i"))

(define rust-bindgen-0.72.1
  (crate-source "bindgen" "0.72.1"
                "15bq73y3wd3x3vxh3z3g72hy08zs8rxg1f0i1xsrrd6g16spcdwr"))

(define rust-binstall-tar-0.4.42
  (crate-source "binstall-tar" "0.4.42"
                "0jh1ig86fw8r6bfr9gdbq90m9265gp22wfsg73rqsp9vfrr0sqp3"))

(define rust-bisection-0.1.0
  (crate-source "bisection" "0.1.0"
                "1hx80j7lmj3mg093psrnf5llmyksqg078jsbrzkcq3mb3fd0f7h2"))

(define rust-bit-field-0.10.3
  (crate-source "bit_field" "0.10.3"
                "1ikhbph4ap4w692c33r8bbv6yd2qxm1q3f64845grp1s6b3l0jqy"))

(define rust-bit-set-0.5.3
  (crate-source "bit-set" "0.5.3"
                "1wcm9vxi00ma4rcxkl3pzzjli6ihrpn9cfdi0c5b4cvga2mxs007"))

(define rust-bit-set-0.6.0
  (crate-source "bit-set" "0.6.0"
                "0kzlffh7gp1ks2jjh3cyvkrqhgg99qc9b81k26di0hi70c71lj7h"))

(define rust-bit-set-0.8.0
  (crate-source "bit-set" "0.8.0"
                "18riaa10s6n59n39vix0cr7l2dgwdhcpbcm97x1xbyfp1q47x008"))

(define rust-bit-vec-0.6.3
  (crate-source "bit-vec" "0.6.3"
                "1ywqjnv60cdh1slhz67psnp422md6jdliji6alq0gmly2xm9p7rl"))

(define rust-bit-vec-0.7.0
  (crate-source "bit-vec" "0.7.0"
                "08kzw2z8hr4yhm80mr5k62ilir6q3gm35f56717s7h6ghzr4zifj"))

(define rust-bit-vec-0.8.0
  (crate-source "bit-vec" "0.8.0"
                "1xxa1s2cj291r7k1whbxq840jxvmdsq9xgh7bvrxl46m80fllxjy"))

(define rust-bitflags-1.3.2
  (crate-source "bitflags" "1.3.2"
                "12ki6w8gn1ldq7yz9y680llwk5gmrhrzszaa17g1sbrw2r2qvwxy"))

(define rust-bitflags-2.10.0
  (crate-source "bitflags" "2.10.0"
                "1lqxwc3625lcjrjm5vygban9v8a6dlxisp1aqylibiaw52si4bl1"))

(define rust-bitflags-2.11.0
  (crate-source "bitflags" "2.11.0"
                "1bwjibwry5nfwsfm9kjg2dqx5n5nja9xymwbfl6svnn8jsz6ff44"))

(define rust-bitflags-2.6.0
  (crate-source "bitflags" "2.6.0"
                "1pkidwzn3hnxlsl8zizh0bncgbjnw7c41cx7bby26ncbzmiznj5h"))

(define rust-bitflags-2.8.0
  (crate-source "bitflags" "2.8.0"
                "0dixc6168i98652jxf0z9nbyn0zcis3g6hi6qdr7z5dbhcygas4g"))

(define rust-bitflags-2.9.4
  (crate-source "bitflags" "2.9.4"
                "157kkcv8s7vk6d17dar1pa5cqcz4c8pdrn16wm1ld7jnr86d2q92"))

(define rust-bitmaps-2.1.0
  (crate-source "bitmaps" "2.1.0"
                "18k4mcwxl96yvii5kcljkpb8pg5j4jj1zbsdn26nsx4r83846403"))

(define rust-bitmaps-3.2.1
  (crate-source "bitmaps" "3.2.1"
                "1mivd3wyyham6c8y21nq3ka29am6v8hqn7lzmwf91aks2fq89l51"))

(define rust-bitstream-io-4.9.0
  (crate-source "bitstream-io" "4.9.0"
                "0mqpwqy8cqnaqr4wkpk7qy7fjp4x6vxaf8z2hprbvimj3nfvvm30"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-bitvec-1.0.1
  (crate-source "bitvec" "1.0.1"
                "173ydyj2q5vwj88k6xgjnfsshs4x9wbvjjv7sm0h36r34hn87hhv"))

(define rust-blake2-0.10.6
  (crate-source "blake2" "0.10.6"
                "1zlf7w7gql12v61d9jcbbswa3dw8qxsjglylsiljp9f9b3a2ll26"
                #:snippet '(delete-file-recursively "tests")))

(define rust-blake3-1.8.3
  (crate-source "blake3" "1.8.3"
                "0b9ay320z90xs5hyk48l1v3208yyvdy3gs3nnlb7xyxkaxyyys14"))

(define rust-block-buffer-0.10.4
  (crate-source "block-buffer" "0.10.4"
                "0w9sa2ypmrsqqvc20nhwr75wbb5cjr4kkyhpjm1z1lv2kdicfy1h"))

(define rust-block-buffer-0.12.0
  (crate-source "block-buffer" "0.12.0"
                "1glh8w49a7cj0wlkalyn9j605jzf2ss0lg8dqq5xh8cr2q451lyd"))

(define rust-block-padding-0.3.3
  (crate-source "block-padding" "0.3.3"
                "14wdad0r1qk5gmszxqd8cky6vx8qg7c153jv981mixzrpzmlz2d8"))

(define rust-block2-0.6.2
  (crate-source "block2" "0.6.2"
                "1xcfllzx6c3jc554nmb5qy6xmlkl6l6j5ib4wd11800n0n3rvsyd"))

(define rust-blocking-1.6.2
  (crate-source "blocking" "1.6.2"
                "08bz3f9agqlp3102snkvsll6wc9ag7x5m1xy45ak2rv9pq18sgz8"))

(define rust-blowfish-0.9.1
  (crate-source "blowfish" "0.9.1"
                "1mw7bvj3bg5w8vh9xw9xawqh7ixk2xwsxkj34ph96b9b1z6y44p4"
                #:snippet '(delete-file-recursively "tests")))

(define rust-bon-3.8.2
  (crate-source "bon" "3.8.2"
                "0p4244c3zqkbg3dr9zwys2y88r8zyxyflqp2j6w85pcf2zn5aii3"))

(define rust-bon-macros-3.8.2
  (crate-source "bon-macros" "3.8.2"
                "0rgkv1if1448cnda467l8jp7jhva3ln3vvpyq2rhxv9qkhi2gv49"))

(define rust-boxcar-0.2.14
  (crate-source "boxcar" "0.2.14"
                "0vksx6zjnkqwxsm2bp21vhmc35dqlmhjgzr69cdxm10awkm4pxin"))

(define rust-bstr-1.12.0
  (crate-source "bstr" "1.12.0"
                "195i0gd7r7jg7a8spkmw08492n7rmiabcvz880xn2z8dkp8i6h93"))

(define rust-bstr-1.12.1
  (crate-source "bstr" "1.12.1"
                "1arc1v7h5l86vd6z76z3xykjzldqd5icldn7j9d3p7z6x0d4w133"))

(define rust-built-0.8.0
  (crate-source "built" "0.8.0"
                "0r5f08lpjsr6j5ajkbmd0ymfmajpq8ddbfvi8ji8rx48y88qzbgl"))

(define rust-bumpalo-3.16.0
  (crate-source "bumpalo" "3.16.0"
                "0b015qb4knwanbdlp1x48pkb4pm57b8gidbhhhxr900q2wb6fabr"))

(define rust-bumpalo-3.19.0
  (crate-source "bumpalo" "3.19.0"
                "0hsdndvcpqbjb85ghrhska2qxvp9i75q2vb70hma9fxqawdy9ia6"))

(define rust-bumpalo-3.19.1
  (crate-source "bumpalo" "3.19.1"
                "044555i277xcinmqs7nnv8n5y4fqfi4l4lp1mp3i30vsidrxrnax"))

(define rust-bumpalo-3.20.1
  (crate-source "bumpalo" "3.20.1"
                "1d6r4i5sd96xzjdfy15mvfbzyl8i4n143blll81gd80hgljq2vsw"))

(define rust-bumpalo-3.20.2
  (crate-source "bumpalo" "3.20.2"
                "1jrgxlff76k9glam0akhwpil2fr1w32gbjdf5hpipc7ld2c7h82x"))

(define rust-by-address-1.2.1
  (crate-source "by_address" "1.2.1"
                "01idmag3lcwnnqrnnyik2gmbrr34drsi97q15ihvcbbidf2kryk4"))

(define rust-bytecheck-0.8.2
  (crate-source "bytecheck" "0.8.2"
                "12yasgcsxapxnpiv2ac3jzvmc69zy3gj7isss4ch9jpdq2i37ahc"))

(define rust-bytecheck-derive-0.8.2
  (crate-source "bytecheck_derive" "0.8.2"
                "1ncjsg08a6kawhxhy24rpxn287yclbprbc7034i1v0ninn15wf49"))

(define rust-bytecount-0.6.9
  (crate-source "bytecount" "0.6.9"
                "0pinq0n8zza8qr2lyc3yf17k963129kdbf0bwnmvdk1bpvh14n0p"))

(define rust-bytemuck-1.23.1
  (crate-source "bytemuck" "1.23.1"
                "08ilqv7x5lckj82i41j5lx2is9krcxiibgrs9pispr245rwsaxjw"))

(define rust-bytemuck-1.24.0
  (crate-source "bytemuck" "1.24.0"
                "1x65wc9kwf0dfnmglkl8r46d29pfl7yilll5wh9bcf0g6a0gbg8z"))

(define rust-bytemuck-1.25.0
  (crate-source "bytemuck" "1.25.0"
                "1v1z32igg9zq49phb3fra0ax5r2inf3aw473vldnm886sx5vdvy8"))

(define rust-bytemuck-derive-1.10.2
  (crate-source "bytemuck_derive" "1.10.2"
                "1zvmjmw1sdmx9znzm4dpbb2yvz9vyim8w6gp4z256l46qqdvvazr"))

(define rust-byteorder-1.5.0
  (crate-source "byteorder" "1.5.0"
                "0jzncxyf404mwqdbspihyzpkndfgda450l0893pz5xj685cg5l0z"))

(define rust-byteorder-lite-0.1.0
  (crate-source "byteorder-lite" "0.1.0"
                "15alafmz4b9az56z6x7glcbcb6a8bfgyd109qc3bvx07zx4fj7wg"))

(define rust-bytes-1.10.1
  (crate-source "bytes" "1.10.1"
                "0smd4wi2yrhp5pmq571yiaqx84bjqlm1ixqhnvfwzzc6pqkn26yp"))

(define rust-bytes-1.11.1
  (crate-source "bytes" "1.11.1"
                "0czwlhbq8z29wq0ia87yass2mzy1y0jcasjb8ghriiybnwrqfx0y"))

(define rust-bytes-1.7.2
  (crate-source "bytes" "1.7.2"
                "1wzs7l57iwqmrszdpr2mmqf1b1hgvpxafc30imxhnry0zfl9m3a2"))

(define rust-bytes-utils-0.1.4
  (crate-source "bytes-utils" "0.1.4"
                "0dcd0lxfpj367j9nwm7izj4mkib3slg61rg4wqmpw0kvfnlf7bvx"))

(define rust-bytesize-2.3.1
  (crate-source "bytesize" "2.3.1"
                "18vjp7wfik0xi54l3z2314s7zxjyywa4vvwhilawnas2nbkixnbb"))

(define rust-bzip2-0.4.4
  (crate-source "bzip2" "0.4.4"
                "1y27wgqkx3k2jmh4k26vra2kqjq1qc1asww8hac3cv1zxyk1dcdx"
                #:snippet '(delete-file-recursively "tests")))

(define rust-bzip2-0.5.2
  (crate-source "bzip2" "0.5.2"
                "0iya6nbj0p2y8jss0z05yncc5hadry164fw3zva01y06v4igpv29"
                #:snippet '(delete-file-recursively "tests")))

(define rust-bzip2-0.6.1
  (crate-source "bzip2" "0.6.1"
                "0v1lgjxy944fdvsl97wmqs7f288crv7xddalk6y82jpk4jn3z9gk"
                #:snippet '(delete-file-recursively "tests")))

(define rust-bzip2-sys-0.1.11+1.0.8
  (crate-source "bzip2-sys" "0.1.11+1.0.8"
                "1p2crnv8d8gpz5c2vlvzl0j55i3yqg5bi0kwsl1531x77xgraskk"
                #:snippet
                '(begin
                   (delete-file-recursively "bzip2-1.0.8")
                   (delete-file "build.rs")
                   ;; Inspired by Debian's patch.
                   (with-output-to-file "build.rs"
                     (lambda _
                       (format #t "fn main() {~@
                        println!(\"cargo:rustc-link-lib=bz2\");~@
                        }~%"))))))

(define rust-bzip2-sys-0.1.13+1.0.8
  (crate-source "bzip2-sys" "0.1.13+1.0.8"
                "056c39pgjh4272bdslv445f5ry64xvb0f7nph3z7860ln8rzynr2"
                #:snippet
                '(begin
                   (delete-file-recursively "bzip2-1.0.8")
                   (delete-file "build.rs")
                   ;; Inspired by Debian's patch.
                   (with-output-to-file "build.rs"
                     (lambda _
                       (format #t "fn main() {~@
                        println!(\"cargo:rustc-link-lib=bz2\");~@
                        }~%"))))))

(define rust-cacache-13.1.0
  (crate-source "cacache" "13.1.0"
                "02v7cm5q4ijyf7vrk3kiwa8dsclnczs1qy6ypq5jcbkv3is66l2w"))

(define rust-cache-control-0.2.0
  (crate-source "cache_control" "0.2.0"
                "1vir1yj1phyc2xsc68d086n5rskzjrgi9g4f41fjph876bxsbwhv"))

(define rust-calm-io-0.1.1
  (crate-source "calm_io" "0.1.1"
                "0pzsp3kiq978cgsffd1fvxkrn8ng6mizil3sq47djhpy023n181f"))

(define rust-calmio-filters-0.1.0
  (crate-source "calmio_filters" "0.1.0"
                "18kcrw4hx3mx6a13qxcznizdq2lnirnspdqblik6gmjwazs02rc4"))

(define rust-camino-1.1.10
  (crate-source "camino" "1.1.10"
                "1asw3160i5x2r98lsfym3my8dps0fyk25qi206bddn3i271mp90d"))

(define rust-camino-1.2.2
  (crate-source "camino" "1.2.2"
                "0j0ayqfbbl8bxg0795ssk1hzkjix3dvl2kk63hdgzf9cd5nscag6"))

(define rust-cargo-metadata-0.20.0
  (crate-source "cargo_metadata" "0.20.0"
                "00i5m052f9p01q2fcsrsvh1w9dfrwm9jpswm1q3r6l0kqv7kay2g"))

(define rust-cargo-metadata-0.23.1
  (crate-source "cargo_metadata" "0.23.1"
                "1sddycfscjy47av3ykzykqgz8zjds0i00gcxs76vw4x1n0bpv67g"))

(define rust-cargo-platform-0.1.7
  (crate-source "cargo-platform" "0.1.7"
                "0gq5hzh08blsndjfpl4zg212817bnds7vh9xqkngl5mfy83qhk39"))

(define rust-cargo-platform-0.2.0
  (crate-source "cargo-platform" "0.2.0"
                "1m7bk5ry59lz52kwm0xir0skflb5z7gdxrjf79d66hz319n2r644"))

(define rust-cargo-platform-0.3.2
  (crate-source "cargo-platform" "0.3.2"
                "10k0bvf5lnsndqgd92qxx3a2lask5nh2w2k568gz04cg2kkc1847"))

(define rust-cargo-toml-0.22.3
  (crate-source "cargo_toml" "0.22.3"
                "0xvbl0nbi84hvhxiy0brmfvcn63bmj88799fjzsc204w5mcpqjrp"))

(define rust-cargo-util-0.2.23
  (crate-source "cargo-util" "0.2.23"
                "03m5vkg1axnixhrv28rgd51awz59jiarl3x61cxk2y65m9gwkfjz"))

(define rust-cargo-util-0.2.25
  (crate-source "cargo-util" "0.2.25"
                "0yy80w3bq4f83jb9bg9ifffr2ccslml7xc4mbhiy1ja04v33zbh3"))

(define rust-cargo-util-schemas-0.2.0
  (crate-source "cargo-util-schemas" "0.2.0"
                "1jncrbsh5w8pl968a04893mwkaq0cgav19zyy6wpwj4lmj02fgg6"))

(define rust-cassowary-0.3.0
  (crate-source "cassowary" "0.3.0"
                "0lvanj0gsk6pc1chqrh4k5k0vi1rfbgzmsk46dwy3nmrqyw711nz"))

(define rust-cast-0.3.0
  (crate-source "cast" "0.3.0"
                "1dbyngbyz2qkk0jn2sxil8vrz3rnpcj142y184p9l4nbl9radcip"))

(define rust-castaway-0.1.2
  (crate-source "castaway" "0.1.2"
                "1xhspwy477qy5yg9c3jp713asxckjpx0vfrmz5l7r5zg7naqysd2"))

(define rust-castaway-0.2.3
  (crate-source "castaway" "0.2.3"
                "1mf0wypwnkpa1hi0058vp8g7bjh2qraip2qv7dmak7mg1azfkfha"))

(define rust-castaway-0.2.4
  (crate-source "castaway" "0.2.4"
                "0nn5his5f8q20nkyg1nwb40xc19a08yaj4y76a8q2y3mdsmm3ify"))

(define rust-cbc-0.1.2
  (crate-source "cbc" "0.1.2"
                "19l9y9ccv1ffg6876hshd123f2f8v7zbkc4nkckqycxf8fajmd96"
                #:snippet '(delete-file-recursively "tests")))

(define rust-cc-1.1.28
  (crate-source "cc" "1.1.28"
                "1hdzh7161ixzmk6znpzdx0ldqw1rlrk0d6xf3h7881xblfvf701f"))

(define rust-cc-1.2.10
  (crate-source "cc" "1.2.10"
                "0aaj2ivamhfzhgb9maasnfkh03s2mzhzpzwrkghgzbkfnv5qy80k"))

(define rust-cc-1.2.30
  (crate-source "cc" "1.2.30"
                "1rqs46vb04ffqlpi6kjwfmvvvf64y6jkdn1faql30sfa0yb11v6y"))

(define rust-cc-1.2.48
  (crate-source "cc" "1.2.48"
                "0fk37741p34v904a49zcli9b65fmmir7sa06z3v95f6k1szvv0f4"))

(define rust-cc-1.2.53
  (crate-source "cc" "1.2.53"
                "0cjrx2nzlz8l93p4sfymjgsv0jicvfphd6hyhk5gyxbi2z72ypbm"))

(define rust-cc-1.2.55
  (crate-source "cc" "1.2.55"
                "0adx36r84c7rscv853a71nd3d5gsb1jf438gnl4syd5fah4nmcj7"))

(define rust-cc-1.2.56
  (crate-source "cc" "1.2.56"
                "1chvh9g2izhqad7vzy4cc7xpdljdvqpsr6x6hv1hmyqv3mlkbgxf"))

(define rust-cc-1.2.58
  (crate-source "cc" "1.2.58"
                "1qb0zyqhn8pqzdp7d3scm19zmvgvbyh3iabmj1q7fc4ynva2isg1"))

(define rust-cesu8-1.1.0
  (crate-source "cesu8" "1.1.0"
                "0g6q58wa7khxrxcxgnqyi9s1z2cjywwwd3hzr5c55wskhx6s0hvd"))

(define rust-cexpr-0.6.0
  (crate-source "cexpr" "0.6.0"
                "0rl77bwhs5p979ih4r0202cn5jrfsrbgrksp40lkfz5vk1x3ib3g"))

(define rust-cfg-aliases-0.1.1
  (crate-source "cfg_aliases" "0.1.1"
                "17p821nc6jm830vzl2lmwz60g3a30hcm33nk6l257i1rjdqw85px"))

(define rust-cfg-aliases-0.2.1
  (crate-source "cfg_aliases" "0.2.1"
                "092pxdc1dbgjb6qvh83gk56rkic2n2ybm4yvy76cgynmzi3zwfk1"))

(define rust-cfg-if-0.1.10
  (crate-source "cfg-if" "0.1.10"
                "08h80ihs74jcyp24cd75wwabygbbdgl05k6p5dmq8akbr78vv1a7"))

(define rust-cfg-if-1.0.0
  (crate-source "cfg-if" "1.0.0"
                "1za0vb97n4brpzpv8lsbnzmq5r8f2b0cpqqr0sy8h5bn751xxwds"))

(define rust-cfg-if-1.0.1
  (crate-source "cfg-if" "1.0.1"
                "0s0jr5j797q1vqjcd41l0v5izlmlqm7lxy512b418xz5r65mfmcm"))

(define rust-cfg-if-1.0.4
  (crate-source "cfg-if" "1.0.4"
                "008q28ajc546z5p2hcwdnckmg0hia7rnx52fni04bwqkzyrghc4k"))

(define rust-chacha20-0.10.0
  (crate-source "chacha20" "0.10.0"
                "00bn2rn8l68qvlq93mhq7b4ns4zy9qbjsyjbb9kljgl4hqr9i3bg"
                #:snippet '(delete-file-recursively "tests")))

(define rust-chacha20-0.9.1
  (crate-source "chacha20" "0.9.1"
                "0678wipx6kghp71hpzhl2qvx80q7caz3vm8vsvd07b1fpms3yqf3"
                #:snippet '(delete-file-recursively "tests")))

(define rust-chacha20poly1305-0.10.1
  (crate-source "chacha20poly1305" "0.10.1"
                "0dfwq9ag7x7lnd0znafpcn8h7k4nfr9gkzm0w7sc1lcj451pkk8h"
                #:snippet '(delete-file-recursively "tests")))

(define rust-chardetng-0.1.17
  (crate-source "chardetng" "0.1.17"
                "1spikjcnblwa5n1nnk46fxkwn86yfiqxgs47h4yaw23vbfvg1f0l"))

(define rust-charset-0.1.5
  (crate-source "charset" "0.1.5"
                "0zkwcw525qwcqsdf74l9d2r6m69yxfxb4kgywp3q9fklgjq2gygi"))

(define rust-chrono-0.4.38
  (crate-source "chrono" "0.4.38"
                "009l8vc5p8750vn02z30mblg4pv2qhkbfizhfwmzc6vpy5nr67x2"))

(define rust-chrono-0.4.39
  (crate-source "chrono" "0.4.39"
                "09g8nf409lb184kl9j4s85k0kn8wzgjkp5ls9zid50b886fwqdky"))

(define rust-chrono-0.4.42
  (crate-source "chrono" "0.4.42"
                "1lp8iz9js9jwxw0sj8yi59v54lgvwdvm49b9wch77f25sfym4l0l"))

(define rust-chrono-0.4.43
  (crate-source "chrono" "0.4.43"
                "06312amlyys4kkjazl13mbxw0j2f7zxygzjkr1yk7s2sn57p9i7s"))

(define rust-chrono-0.4.44
  (crate-source "chrono" "0.4.44"
                "1c64mk9a235271j5g3v4zrzqqmd43vp9vki7vqfllpqf5rd0fwy6"))

(define rust-chrono-tz-0.9.0
  (crate-source "chrono-tz" "0.9.0"
                "1fvicqrlmdsjkrgxr7bxfd62i9w2qi2b6iv4w85av5syvqlqnsck"))

(define rust-chrono-tz-build-0.3.0
  (crate-source "chrono-tz-build" "0.3.0"
                "1c8ixwwwsn9kgs1dr5mz963p0fgw9j9p7fzb3w2c7y8xhkp8l20c"))

(define rust-ci-info-0.14.15
  (crate-source "ci_info" "0.14.15"
                "08rzcgfsprxlxsjsp75mfrsmm4farlbni9vsm0rmq46c0anjwl3x"
                #:snippet '(delete-file-recursively "docs")))

(define rust-ciborium-0.2.2
  (crate-source "ciborium" "0.2.2"
                "03hgfw4674im1pdqblcp77m7rc8x2v828si5570ga5q9dzyrzrj2"))

(define rust-ciborium-io-0.2.2
  (crate-source "ciborium-io" "0.2.2"
                "0my7s5g24hvp1rs1zd1cxapz94inrvqpdf1rslrvxj8618gfmbq5"))

(define rust-ciborium-ll-0.2.2
  (crate-source "ciborium-ll" "0.2.2"
                "1n8g4j5rwkfs3rzfi6g1p7ngmz6m5yxsksryzf5k72ll7mjknrjp"))

(define rust-cipher-0.4.4
  (crate-source "cipher" "0.4.4"
                "1b9x9agg67xq5nq879z66ni4l08m6m3hqcshk37d4is4ysd3ngvp"))

(define rust-clang-sys-1.8.1
  (crate-source "clang-sys" "1.8.1"
                "1x1r9yqss76z8xwpdanw313ss6fniwc1r7dzb5ycjn0ph53kj0hb"))

(define rust-clap-4.5.19
  (crate-source "clap" "4.5.19"
                "0586lgxw68hc7x7bqk349778jshh1l9i98l6vzcji2lpnx6p9rbv"))

(define rust-clap-4.5.27
  (crate-source "clap" "4.5.27"
                "15j720q1z953h1qxm2q5nwkmyhhl2vb45v017rqlhjrbk12h36vn"))

(define rust-clap-4.5.48
  (crate-source "clap" "4.5.48"
                "1bjz3d7bavy13ph2a6rm3c9y02ak70b195xakii7h6q2xarln4z2"))

(define rust-clap-4.5.53
  (crate-source "clap" "4.5.53"
                "1y035lyy5w2xx83q4c3jiy75928ldm1x2bi8ylslkgx12bh41qy9"))

(define rust-clap-4.5.54
  (crate-source "clap" "4.5.54"
                "15737jmai272j6jh4ha4dq4ap14ysx2sa5wsjv6zbkvrrnfzzrn6"))

(define rust-clap-4.5.56
  (crate-source "clap" "4.5.56"
                "03mynk7b90qcl6rv9cji84vpsgjhgc3wa96cgaai8fp361jacp57"))

(define rust-clap-4.5.58
  (crate-source "clap" "4.5.58"
                "01k8bsz52dy3zbmi35dfdcz34zmgl7khpkljjh197qyd3ab9ggk3"))

(define rust-clap-4.5.59
  (crate-source "clap" "4.5.59"
                "16b4kgj909yyshz9kj7nkalbyi46yz1lrhqha54wbbn32x6zgjn5"))

(define rust-clap-4.5.60
  (crate-source "clap" "4.5.60"
                "02h3nzznssjgp815nnbzk0r62y2iw03kdli75c233kirld6z75r7"))

(define rust-clap-builder-4.5.19
  (crate-source "clap_builder" "4.5.19"
                "0jyvmyzh8l9ph81kvvbhpgacgxp6bbks5cl2n9aqy9zq7ryw3yx5"))

(define rust-clap-builder-4.5.27
  (crate-source "clap_builder" "4.5.27"
                "1mys7v60lys8zkwpk49wif9qnja9zamm4dnrsbj40wdmni78h9hv"))

(define rust-clap-builder-4.5.48
  (crate-source "clap_builder" "4.5.48"
                "1jaxnr7ik25r4yxgz657vm8kz62f64qmwxhplmzxz9n0lfpn9fn2"))

(define rust-clap-builder-4.5.53
  (crate-source "clap_builder" "4.5.53"
                "004xasw24a9vvzpiymjkm4khffpyzqwskz7ps8gr1351x89mssyp"))

(define rust-clap-builder-4.5.54
  (crate-source "clap_builder" "4.5.54"
                "001cnl5ccva6z3x5nw3m72zs3bzb650anz1scs7vqhbs5d6wyhps"))

(define rust-clap-builder-4.5.56
  (crate-source "clap_builder" "4.5.56"
                "1w1xwq9qlzbp2zxvk38wvhy73gpxwmcbi00himha0033zb3hfckr"))

(define rust-clap-builder-4.5.58
  (crate-source "clap_builder" "4.5.58"
                "1qi11wancym0zc92ks9y995gkwmhyid7x0j7x7bnkzaxv95if4vz"))

(define rust-clap-builder-4.5.59
  (crate-source "clap_builder" "4.5.59"
                "094fc76nsq3v52r1a9rbwix22cqnda8p2wr2a24j302v0r2sl39p"))

(define rust-clap-builder-4.5.60
  (crate-source "clap_builder" "4.5.60"
                "0xk8mdizvmmn6w5ij5cwhy5pbgyac4w9pfvl6nqmjl7a5hql38i4"))

(define rust-clap-complete-4.5.32
  (crate-source "clap_complete" "4.5.32"
                "0f8cbfky739rsq4s70c95b3idbfxvkqfv38w5ba6dh76kr7iz83l"))

(define rust-clap-complete-4.5.55
  (crate-source "clap_complete" "4.5.55"
                "16i2qv263ndlmnms4vyzdqiqd7y4cqdqz3wbpv2p1bvd912dxax5"))

(define rust-clap-complete-4.5.61
  (crate-source "clap_complete" "4.5.61"
                "14n9lz4bk308p5dq8hvzcln33gdm5z1xmba90465bqpcw8amjq9r"))

(define rust-clap-complete-4.5.65
  (crate-source "clap_complete" "4.5.65"
                "0pdf33fgil55x8a3l5x5gln39wy9xlmpnqkrvr41i1p3np14s2s3"))

(define rust-clap-complete-4.5.66
  (crate-source "clap_complete" "4.5.66"
                "0c8h6x3x1ddldfmhii12hrd92v1av8d18rckdzjs8qciwfvs6my7"))

(define rust-clap-complete-command-0.6.1
  (crate-source "clap_complete_command" "0.6.1"
                "0qhv99j7msqyw7j17hswqwpqbdvqawy8l7ip6rnnh5930n61k3ns"))

(define rust-clap-complete-fig-4.5.2
  (crate-source "clap_complete_fig" "4.5.2"
                "0sy88ybw33ba7qj02caxr9jv03wq1f8rdbrbqw81i5gkiwn1156l"))

(define rust-clap-complete-nushell-4.5.10
  (crate-source "clap_complete_nushell" "4.5.10"
                "06k4bfrp3rbm0bpqadr4kbb60y8hmcsq8kraagh6fx2bsdpwhnv8"))

(define rust-clap-complete-nushell-4.5.8
  (crate-source "clap_complete_nushell" "4.5.8"
                "1kixnzc8rjqjhk189s1jjvg24v21d1ymj7a2knzna7k9jhb9a30a"))

(define rust-clap-derive-4.5.18
  (crate-source "clap_derive" "4.5.18"
                "1ardb26bvcpg72q9myr7yir3a8c83gx7vxk1cccabsd9n73s1ija"))

(define rust-clap-derive-4.5.47
  (crate-source "clap_derive" "4.5.47"
                "174z9g13s85la2nmi8gv8ssjwz77im3rqg5isiinw6hg1fp7xzdv"))

(define rust-clap-derive-4.5.49
  (crate-source "clap_derive" "4.5.49"
                "0wbngw649138v3jwx8pm5x9sq0qsml3sh0sfzyrdxcpamy3m82ra"))

(define rust-clap-derive-4.5.55
  (crate-source "clap_derive" "4.5.55"
                "1r949xis3jmhzh387smd70vc8a3b9734ck3g5ahg59a63bd969x9"))

(define rust-clap-lex-0.7.2
  (crate-source "clap_lex" "0.7.2"
                "15zcrc2fa6ycdzaihxghf48180bnvzsivhf0fmah24bnnaf76qhl"))

(define rust-clap-lex-0.7.4
  (crate-source "clap_lex" "0.7.4"
                "19nwfls5db269js5n822vkc8dw0wjq2h1wf0hgr06ld2g52d2spl"))

(define rust-clap-lex-0.7.5
  (crate-source "clap_lex" "0.7.5"
                "0xb6pjza43irrl99axbhs12pxq4sr8x7xd36p703j57f5i3n2kxr"))

(define rust-clap-lex-0.7.6
  (crate-source "clap_lex" "0.7.6"
                "13cxw9m2rqvplgazgkq2awms0rgf34myc19bz6gywfngi762imx1"))

(define rust-clap-lex-0.7.7
  (crate-source "clap_lex" "0.7.7"
                "0cibsbziyzw2ywar2yh6zllsamhwkblfly565zgi56s3q064prn3"))

(define rust-clap-lex-1.0.0
  (crate-source "clap_lex" "1.0.0"
                "0c8888qi1l9sayqlv666h8s0yxn2qc6jr88v1zagk43mpjjjx0is"))

(define rust-clap-mangen-0.2.23
  (crate-source "clap_mangen" "0.2.23"
                "1ssfnb9fihhdf3xjlxslhqsrnlc4h8v8vkag4zildspv9pyiax7i"))

(define rust-clap-mangen-0.2.31
  (crate-source "clap_mangen" "0.2.31"
                "00b3r0nym6wvgfas1crmsn3205149ynj2hhnjcwgjv88j8xad7j3"))

(define rust-clap-sort-1.0.3
  (crate-source "clap-sort" "1.0.3"
                "1acpxpmrj1vm3b56kz4dvags0jq2apchikacdyx7glhvai53g7rw"))

(define rust-clap-verbosity-flag-2.2.2
  (crate-source "clap-verbosity-flag" "2.2.2"
                "1vb4amgfp20mkfglhx2m4iwxibc74apf9srcbvvjyrh7327176g0"))

(define rust-clap-verbosity-flag-3.0.4
  (crate-source "clap-verbosity-flag" "3.0.4"
                "1513fiasgif7h7nxbnzs3ddkwm6n43lwcz5ph4w99zkjnbxb34lx"))

(define rust-clipboard-win-5.4.1
  (crate-source "clipboard-win" "5.4.1"
                "1m44gqy11rq1ww7jls86ppif98v6kv2wkwk8p17is86zsdq3gq5x"))

(define rust-cloudabi-0.0.3
  (crate-source "cloudabi" "0.0.3"
                "0kxcg83jlihy0phnd2g8c2c303px3l2p3pkjz357ll6llnd5pz6x"))

(define rust-clru-0.6.2
  (crate-source "clru" "0.6.2"
                "0ngyycxpxif84wpjjn0ixywylk95h5iv8fqycg2zsr3f0rpggl6b"))

(define rust-clx-1.3.0
  (crate-source "clx" "1.3.0"
                "1l1lgxfmmsxlyj2ghvzljfj1kmy8lcfc72mb7qss057rz8klxn2z"))

(define rust-cmake-0.1.57
  (crate-source "cmake" "0.1.57"
                "0zgg10qgykig4nxyf7whrqfg7fkk0xfxhiavikmrndvbrm23qi3m"))

(define rust-cmov-0.5.0-pre.0
  (crate-source "cmov" "0.5.0-pre.0"
                "15nfmfdjg6xc562myzgjhbpd7vfizwg270d720g6mgx9g99dl5sl"))

(define rust-cmpv2-0.2.0
  (crate-source "cmpv2" "0.2.0"
                "0fbvg5fh7d7n5cdgnkmqvbih2r3fil91klli21dfw9bfcrd9a6wn"
                #:snippet '(delete-file-recursively "tests")))

(define rust-cms-0.2.3
  (crate-source "cms" "0.2.3"
                "0c5733qqaf3cdg8ykkczwk2x6pllpa4lrhs5kii1jlpxmccw6xvv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-coalesced-map-0.1.2
  (crate-source "coalesced_map" "0.1.2"
                "12rvqhgzhah2mwl83p0lf64vxwhajays58xhvm5r2nwxiajsgxbw"))

(define rust-codegen-0.2.0
  (crate-source "codegen" "0.2.0"
                "07f45z842ippz5kblcb4p7iv27kgqr8f1jfwwxq3073pxl52hqgz"))

(define rust-codespan-reporting-0.11.1
  (crate-source "codespan-reporting" "0.11.1"
                "0vkfay0aqk73d33kh79k1kqxx06ka22894xhqi89crnc6c6jff1m"))

(define rust-codspeed-2.7.2
  (crate-source "codspeed" "2.7.2"
                "15yf7gnb4s1fdvprdpn41yfydxpnv2clyd7lar0ia76zz6fhw2j5"))

(define rust-codspeed-4.0.4
  (crate-source "codspeed" "4.0.4"
                "044mnrkkcahqsi6n0kq1sx2a8fjcabm1wsdzfjrzh0j8jfl2xxnh"))

(define rust-codspeed-criterion-compat-2.7.2
  (crate-source "codspeed-criterion-compat" "2.7.2"
                "0sd5g2q2zp6fzk24bzi42kmn94kw3iygkplcwpypgq90kk5sdccf"))

(define rust-codspeed-criterion-compat-4.0.4
  (crate-source "codspeed-criterion-compat" "4.0.4"
                "1fvsd0s1a2dz61raf0byczg28a243kq7vn0w02rg23zw2p0gnznq"))

(define rust-codspeed-criterion-compat-walltime-4.0.4
  (crate-source "codspeed-criterion-compat-walltime" "4.0.4"
                "003zdp0d4akv5rsizrmz922wnwk8sild13gpy6s3n4j0wjn16mxf"))

(define rust-color-eyre-0.6.5
  (crate-source "color-eyre" "0.6.5"
                "0vgjy8q6c4fin6inh7ik66rkkyjwar3ai8z33vbacckqnkphp4p5"
                #:snippet '(for-each delete-file-recursively '("pictures" "scripts"))))

(define rust-color-print-0.3.7
  (crate-source "color-print" "0.3.7"
                "1x5nrpwwl3n8qawdyywiawv4j6yrd6mxjiz04db7sy8334bm9a9s"))

(define rust-color-print-proc-macro-0.3.7
  (crate-source "color-print-proc-macro" "0.3.7"
                "08la26krj5n9rl2c69hk2j711d4yrrza9bjrbbj0fh75xfsqc8b9"))

(define rust-color-quant-1.1.0
  (crate-source "color_quant" "1.1.0"
                "12q1n427h2bbmmm1mnglr57jaz2dj9apk0plcxw7nwqiai7qjyrx"))

(define rust-color-spantrace-0.3.0
  (crate-source "color-spantrace" "0.3.0"
                "09xl077fs44yvqajmr52mjbghvkfwg6fnd3jpialnd8kvylqxf5q"))

(define rust-colorchoice-1.0.2
  (crate-source "colorchoice" "1.0.2"
                "1h18ph538y8yjmbpaf8li98l0ifms2xmh3rax9666c5qfjfi3zfk"))

(define rust-colorchoice-1.0.3
  (crate-source "colorchoice" "1.0.3"
                "1439m3r3jy3xqck8aa13q658visn71ki76qa93cy55wkmalwlqsv"))

(define rust-colorchoice-1.0.4
  (crate-source "colorchoice" "1.0.4"
                "0x8ymkz1xr77rcj1cfanhf416pc4v681gmkc9dzb3jqja7f62nxh"))

(define rust-colored-2.2.0
  (crate-source "colored" "2.2.0"
                "0g6s7j2qayjd7i3sivmwiawfdg8c8ldy0g2kl4vwk1yk16hjaxqi"))

(define rust-colored-3.0.0
  (crate-source "colored" "3.0.0"
                "0plizddhxc4vgkzdbzky5zggyaqfrmyim2d0n6sb7py9j3nf1q7x"))

(define rust-colored-3.1.1
  (crate-source "colored" "3.1.1"
                "0d5cpbgvyvmmky199s885s6385ykd75q6qg3d2kcxjxq563ldygs"))

(define rust-combine-4.6.7
  (crate-source "combine" "4.6.7"
                "1z8rh8wp59gf8k23ar010phgs0wgf5i8cx4fg01gwcnzfn5k0nms"))

(define rust-comfy-table-7.2.2
  (crate-source "comfy-table" "7.2.2"
                "0ixdw77rly84i5z1mxyw6v8lp1isaawnmgxv5d64n88zrxp5v34m"))

(define rust-compact-str-0.8.0
  (crate-source "compact_str" "0.8.0"
                "0i7nscqyc2szdqpzfqnakcih8mq1f74g4c8b2q9f9cnsdnhw6l30"))

(define rust-compact-str-0.8.1
  (crate-source "compact_str" "0.8.1"
                "0cmgp61hw4fwaakhilwznfgncw2p4wkbvz6dw3i7ibbckh3c8y9v"))

(define rust-compact-str-0.9.0
  (crate-source "compact_str" "0.9.0"
                "0ykhh2scg32lmzxak107pmby6fmnz7qbhsi9i8g9iknfl4ji7nrz"))

(define rust-compression-codecs-0.4.36
  (crate-source "compression-codecs" "0.4.36"
                "0apcl94mz2j4k9z1as5k4sglr782y62gxnspir25md17znk8p0h0"))

(define rust-compression-core-0.4.31
  (crate-source "compression-core" "0.4.31"
                "13cxnh46qvli55aqv04i3l6kiw2835ngp6mr5paa00nidvxlx63m"))

(define rust-concurrent-queue-2.5.0
  (crate-source "concurrent-queue" "2.5.0"
                "0wrr3mzq2ijdkxwndhf79k952cp4zkz35ray8hvsxl96xrx1k82c"))

(define rust-configparser-3.1.0
  (crate-source "configparser" "3.1.0"
                "16v47b7lknb35ragwhj9gzgwfpxs34vn2b97hhaky30ry1r34zp5"))

(define rust-confique-0.3.1
  (crate-source "confique" "0.3.1"
                "1cz030wrn4bq7ylb1zjl8w025ykrzici3hhvlvc8pv3v9vfbpjrk"))

(define rust-confique-macro-0.0.12
  (crate-source "confique-macro" "0.0.12"
                "1aqa424rwcday624ga8mw9xx7hnafh5z4xw384qn9avlq0i83mc5"))

(define rust-console-0.15.11
  (crate-source "console" "0.15.11"
                "1n5gmsjk6isbnw6qss043377kln20lfwlmdk3vswpwpr21dwnk05"))

(define rust-console-0.15.8
  (crate-source "console" "0.15.8"
                "1sz4nl9nz8pkmapqni6py7jxzi7nzqjxzb3ya4kxvmkb0zy867qf"))

(define rust-console-0.16.1
  (crate-source "console" "0.16.1"
                "1x4x6vfi1s55nbr4i77b9r87s213h46lq396sij9fkmidqx78c5l"))

(define rust-console-0.16.2
  (crate-source "console" "0.16.2"
                "1i5y6h3myz38jl9p3gglx5vh9c69kxxajsv3jx0pw8i6i555mr03"))

(define rust-console-api-0.9.0
  (crate-source "console-api" "0.9.0"
                "1lr09fzbaq8gf8wmlbd5k3v3y5h1d7zhs78cj462yzk6nr4rfng8"))

(define rust-console-subscriber-0.5.0
  (crate-source "console-subscriber" "0.5.0"
                "14kmygqvdrks4jmr8ln6wwlgfi199h8q1hxnl5bh95nxv2viajgv"))

(define rust-const-format-0.2.35
  (crate-source "const_format" "0.2.35"
                "1b9h03z3k76ail1ldqxcqmsc4raa7dwgwwqwrjf6wmism5lp9akz"))

(define rust-const-format-proc-macros-0.2.34
  (crate-source "const_format_proc_macros" "0.2.34"
                "0i3pxxcl4xvwq4mlfg3csb4j0n6v0mhj07p6yk0vlvdirznc4mqx"))

(define rust-const-oid-0.10.2
  (crate-source "const-oid" "0.10.2"
                "0p7m286mp8aai4sa72g7ji6qm0d4ns8wg4i4b2hj9p9615zm3vx6"))

(define rust-const-oid-0.9.6
  (crate-source "const-oid" "0.9.6"
                "1y0jnqaq7p2wvspnx7qj76m7hjcqpz73qzvr9l2p9n2s51vr6if2"))

(define rust-const-panic-0.2.15
  (crate-source "const_panic" "0.2.15"
                "0lp6i96dnbpal6k6zdmlpmwa2zgbrpwnjff46jpf7514qjmcsqp2"))

(define rust-const-random-0.1.18
  (crate-source "const-random" "0.1.18"
                "0n8kqz3y82ks8znvz1mxn3a9hadca3amzf33gmi6dc3lzs103q47"))

(define rust-const-random-macro-0.1.16
  (crate-source "const-random-macro" "0.1.16"
                "03iram4ijjjq9j5a7hbnmdngj8935wbsd0f5bm8yw2hblbr3kn7r"))

(define rust-constant-time-eq-0.3.1
  (crate-source "constant_time_eq" "0.3.1"
                "19nwwczii762pwlsm7bpizgjg8hkg1kqi32b2g4rglijklsbhx3w"))

(define rust-constant-time-eq-0.4.2
  (crate-source "constant_time_eq" "0.4.2"
                "16zamq60dq80k3rqlzh9j9cpjhishmh924lnwbplgrnmkkvfylix"))

(define rust-content-inspector-0.2.4
  (crate-source "content_inspector" "0.2.4"
                "0f1gwv4axxw9wck4a4jxlkm7xjjakb3616isll2k0s4chmpadgdp"
                #:snippet '(delete-file-recursively "testdata")))

(define rust-contracts-0.6.7
  (crate-source "contracts" "0.6.7"
                "0zpgjvflc7j6cbq17bx11clfgc1zgiqf1x9yj490b90xai6vk3h0"))

(define rust-convert-case-0.10.0
  (crate-source "convert_case" "0.10.0"
                "1fff1x78mp2c233g68my0ag0zrmjdbym8bfyahjbfy4cxza5hd33"))

(define rust-cookie-factory-0.3.3
  (crate-source "cookie-factory" "0.3.3"
                "18mka6fk3843qq3jw1fdfvzyv05kx7kcmirfbs2vg2kbw9qzm1cq"))

(define rust-coolor-1.1.0
  (crate-source "coolor" "1.1.0"
                "1wr7q2c8l1cmigw3h7yfdpwcz5g5xbwkirsvbjhdchxgwkyjl34q"))

(define rust-core-extensions-1.5.4
  (crate-source "core_extensions" "1.5.4"
                "00vhspf51swhiq084xfflwkirn0nkkrdmkm6krrlzzb909fmxfs2"))

(define rust-core-extensions-proc-macros-1.5.4
  (crate-source "core_extensions_proc_macros" "1.5.4"
                "1sjr8bfdhxis6xkamrkr52kyk6gb9m8f864fzc47d6vhsbn3hgak"))

(define rust-core-foundation-0.10.1
  (crate-source "core-foundation" "0.10.1"
                "1xjns6dqf36rni2x9f47b65grxwdm20kwdg9lhmzdrrkwadcv9mj"))

(define rust-core-foundation-0.9.4
  (crate-source "core-foundation" "0.9.4"
                "13zvbbj07yk3b61b8fhwfzhy35535a583irf23vlcg59j7h9bqci"))

(define rust-core-foundation-sys-0.8.7
  (crate-source "core-foundation-sys" "0.8.7"
                "12w8j73lazxmr1z0h98hf3z623kl8ms7g07jch7n4p8f9nwlhdkp"))

(define rust-core-maths-0.1.1
  (crate-source "core_maths" "0.1.1"
                "0c0dv11ixxpc9bsx5xasvl98mb1dlprzcm6qq6ls3nsygw0mwx3p"))

(define rust-core-models-0.0.4
  (crate-source "core-models" "0.0.4"
                "0i14vqcgaxkdcqgslfn3f6nfvs42xkd1flrxflxlzic3bip4jh09"))

(define rust-core2-0.4.0
  (crate-source "core2" "0.4.0"
                "01f5xv0kf3ds3xm7byg78hycbanb8zlpvsfv4j47y46n3bpsg6xl"))

(define rust-countme-3.0.1
  (crate-source "countme" "3.0.1"
                "0dn62hhvgmwyxslh14r4nlbvz8h50cp5mnn1qhqsw63vs7yva13p"))

(define rust-cpufeatures-0.2.14
  (crate-source "cpufeatures" "0.2.14"
                "1q3qd9qkw94vs7n5i0y3zz2cqgzcxvdgyb54ryngwmjhfbgrg1k0"))

(define rust-cpufeatures-0.2.17
  (crate-source "cpufeatures" "0.2.17"
                "10023dnnaghhdl70xcds12fsx2b966sxbxjq5sxs49mvxqw5ivar"))

(define rust-cpufeatures-0.3.0
  (crate-source "cpufeatures" "0.3.0"
                "00fjhygsqmh4kbxxlb99mcsbspxcai6hjydv4c46pwb67wwl2alb"))

(define rust-cranelift-0.119.1
  (crate-source "cranelift" "0.119.1"
                "03yfyzhskvbl780z6p5jvr3d0x22f114acssxq0wmdjmx2irryfd"))

(define rust-cranelift-assembler-x64-0.119.1
  (crate-source "cranelift-assembler-x64" "0.119.1"
                "1wv1ciwhk707zr8s2vvaq4fbxa5lmdf8pkk30gmr2w1qc9w0971m"))

(define rust-cranelift-assembler-x64-meta-0.119.1
  (crate-source "cranelift-assembler-x64-meta" "0.119.1"
                "1jm1gb7b8dx6pxc9a1nys47m82w88xyml4igjafy1kczlbyjmxkb"))

(define rust-cranelift-bforest-0.119.1
  (crate-source "cranelift-bforest" "0.119.1"
                "00yfbmdjbhm9d51cdka7mls1x9d4f5py37l6j5bybnpbf4s2fdrm"))

(define rust-cranelift-bitset-0.119.1
  (crate-source "cranelift-bitset" "0.119.1"
                "1s9w1pqbnaclw2q1b4h4irzayv71zdl8gbfi5a28yl3wf7hzswmq"))

(define rust-cranelift-codegen-0.119.1
  (crate-source "cranelift-codegen" "0.119.1"
                "1qd5n2hws83d5ldlc1y7kssx2jzyq2md71yrq1fri7zbk3wlx9sj"))

(define rust-cranelift-codegen-meta-0.119.1
  (crate-source "cranelift-codegen-meta" "0.119.1"
                "0jh093ay4cwk77n91y4x75bcrxgplyy1azg3wwl9rdm7p4raa13s"))

(define rust-cranelift-codegen-shared-0.119.1
  (crate-source "cranelift-codegen-shared" "0.119.1"
                "15gq78k2z2vijdc735babn1s0hrskizmnwfiddc7vsy6fihmbi4m"))

(define rust-cranelift-control-0.119.1
  (crate-source "cranelift-control" "0.119.1"
                "08n5s76b5dvsg37yaz8ags715y35adq8kwznlyz2sd8y4apfkn0q"))

(define rust-cranelift-entity-0.119.1
  (crate-source "cranelift-entity" "0.119.1"
                "1b949fak5wv7m10picr871qh7xbdcj5p2yxv9yx8dk37299hpla0"))

(define rust-cranelift-frontend-0.119.1
  (crate-source "cranelift-frontend" "0.119.1"
                "00rsg0gy7z8n8rwphl3mqr746hz2iw0nb2808dbnaz9mfmphwm07"))

(define rust-cranelift-isle-0.119.1
  (crate-source "cranelift-isle" "0.119.1"
                "1h0zwn6fbdafj8m5fdmbhfacrwh1z5k2vkifakzsfm7lgbl0j29y"))

(define rust-cranelift-jit-0.119.1
  (crate-source "cranelift-jit" "0.119.1"
                "0ygl28prbkdxa3q52mjycxj4805nlpqzqf28vahf1n5f10mvslz3"))

(define rust-cranelift-module-0.119.1
  (crate-source "cranelift-module" "0.119.1"
                "0jd7kic0hfavrmi8ly5fnsf26sjnv408jk06c3alc5zrqq7ad7r7"))

(define rust-cranelift-native-0.119.1
  (crate-source "cranelift-native" "0.119.1"
                "05vywkg9wyq3m39cr56awsbvx1m13i7na2yv9gwgi88y81ikjbaz"))

(define rust-cranelift-srcgen-0.119.1
  (crate-source "cranelift-srcgen" "0.119.1"
                "0h4h5a25mjs0bmhp3apsfqj7k4l1ksr2bjfhvbazgdq6ljq5hdc2"))

(define rust-crc-3.2.1
  (crate-source "crc" "3.2.1"
                "0dnn23x68qakzc429s1y9k9y3g8fn5v9jwi63jcz151sngby9rk9"))

(define rust-crc-3.3.0
  (crate-source "crc" "3.3.0"
                "0xg6yg57lbyzf69y8znq5gjb333w1fnlis2gnjg38blwffrx644p"))

(define rust-crc-catalog-2.4.0
  (crate-source "crc-catalog" "2.4.0"
                "1xg7sz82w3nxp1jfn425fvn1clvbzb3zgblmxsyqpys0dckp9lqr"))

(define rust-crc-fast-1.6.0
  (crate-source "crc-fast" "1.6.0"
                "1wszqvcbnva9jbrgj5wkz8l7hqs5hsyna5hhg2yyivpgzq4jvp3d"))

(define rust-crc-fast-1.9.0
  (crate-source "crc-fast" "1.9.0"
                "0gd8hwfnqnpj1g4cmw5y5fsh31gcfkp89zx0bfzv20b05k52mn9g"))

(define rust-crc32c-0.6.8
  (crate-source "crc32c" "0.6.8"
                "0iwyr3jivcnhylczqgk1rkpp9b46r25vi5dj1y7il29dc8hsyirs"))

(define rust-crc32fast-1.4.2
  (crate-source "crc32fast" "1.4.2"
                "1czp7vif73b8xslr3c9yxysmh9ws2r8824qda7j47ffs9pcnjxx9"))

(define rust-crc32fast-1.5.0
  (crate-source "crc32fast" "1.5.0"
                "04d51liy8rbssra92p0qnwjw8i9rm9c4m3bwy19wjamz1k4w30cl"))

(define rust-criterion-0.5.1
  (crate-source "criterion" "0.5.1"
                "0bv9ipygam3z8kk6k771gh9zi0j0lb9ir0xi1pc075ljg80jvcgj"))

(define rust-criterion-0.8.1
  (crate-source "criterion" "0.8.1"
                "1gw6v0qw8kr7gdl6if6912akmnc4xcidrs9ky93fxc3vfm3k922d"))

(define rust-criterion-plot-0.5.0
  (crate-source "criterion-plot" "0.5.0"
                "1c866xkjqqhzg4cjvg01f8w6xc1j3j7s58rdksl52skq89iq4l3b"))

(define rust-criterion-plot-0.8.1
  (crate-source "criterion-plot" "0.8.1"
                "1r5jhzih1cv32s3jfsn9zrd5apgrmij039dzrg78vaigxa0kz57d"))

(define rust-crmf-0.2.0
  (crate-source "crmf" "0.2.0"
                "14pdc9czxcjzwy7p5rkwh6n100f087n04wjv9gggb1svdnwj3zin"
                #:snippet '(delete-file-recursively "tests")))

(define rust-crokey-1.4.0
  (crate-source "crokey" "1.4.0"
                "0z2bhmk3vf6fvhvy8dnb697mvynl7sxcv5xbfif56s510spkv9h4"))

(define rust-crokey-proc-macros-1.4.0
  (crate-source "crokey-proc_macros" "1.4.0"
                "0cdjjdyffz7dvpikxdy2ngp7fgn5jlc84nfhsl5lkz2m92hi2zw4"))

(define rust-crossbeam-0.8.4
  (crate-source "crossbeam" "0.8.4"
                "1a5c7yacnk723x0hfycdbl91ks2nxhwbwy46b8y5vyy0gxzcsdqi"))

(define rust-crossbeam-channel-0.5.15
  (crate-source "crossbeam-channel" "0.5.15"
                "1cicd9ins0fkpfgvz9vhz3m9rpkh6n8d3437c3wnfsdkd3wgif42"))

(define rust-crossbeam-deque-0.8.5
  (crate-source "crossbeam-deque" "0.8.5"
                "03bp38ljx4wj6vvy4fbhx41q8f585zyqix6pncz1mkz93z08qgv1"))

(define rust-crossbeam-deque-0.8.6
  (crate-source "crossbeam-deque" "0.8.6"
                "0l9f1saqp1gn5qy0rxvkmz4m6n7fc0b3dbm6q1r5pmgpnyvi3lcx"))

(define rust-crossbeam-epoch-0.9.18
  (crate-source "crossbeam-epoch" "0.9.18"
                "03j2np8llwf376m3fxqx859mgp9f83hj1w34153c7a9c7i5ar0jv"))

(define rust-crossbeam-queue-0.3.12
  (crate-source "crossbeam-queue" "0.3.12"
                "059igaxckccj6ndmg45d5yf7cm4ps46c18m21afq3pwiiz1bnn0g"))

(define rust-crossbeam-utils-0.8.20
  (crate-source "crossbeam-utils" "0.8.20"
                "100fksq5mm1n7zj242cclkw6yf7a4a8ix3lvpfkhxvdhbda9kv12"))

(define rust-crossbeam-utils-0.8.21
  (crate-source "crossbeam-utils" "0.8.21"
                "0a3aa2bmc8q35fb67432w16wvi54sfmb69rk9h5bhd18vw0c99fh"))

(define rust-crossterm-0.28.1
  (crate-source "crossterm" "0.28.1"
                "1im9vs6fvkql0sr378dfr4wdm1rrkrvr22v4i8byz05k1dd9b7c2"
                #:snippet '(delete-file-recursively "docs")))

(define rust-crossterm-0.29.0
  (crate-source "crossterm" "0.29.0"
                "0yzqxxd90k7d2ac26xq1awsznsaq0qika2nv1ik3p0vzqvjg5ffq"
                #:snippet '(delete-file-recursively "docs")))

(define rust-crossterm-winapi-0.9.1
  (crate-source "crossterm_winapi" "0.9.1"
                "0axbfb2ykbwbpf1hmxwpawwfs8wvmkcka5m561l7yp36ldi7rpdc"))

(define rust-crunchy-0.2.3
  (crate-source "crunchy" "0.2.3"
                "0aa9k4izp962qlsn5ndgw2zq62mizcpnkns8bxscgz3gqr35knj3"))

(define rust-crunchy-0.2.4
  (crate-source "crunchy" "0.2.4"
                "1mbp5navim2qr3x48lyvadqblcxc1dm0lqr0swrkkwy2qblvw3s6"))

(define rust-crypto-bigint-0.4.9
  (crate-source "crypto-bigint" "0.4.9"
                "1vqprgj0aj1340w186zyspi58397ih78jsc0iydvhs6zrlilnazg"))

(define rust-crypto-bigint-0.5.5
  (crate-source "crypto-bigint" "0.5.5"
                "0xmbdff3g6ii5sbxjxc31xfkv9lrmyril4arh3dzckd4gjsjzj8d"))

(define rust-crypto-bigint-0.7.0-rc.18
  (crate-source "crypto-bigint" "0.7.0-rc.18"
                "06as72j2qwjgkl4glp4syv1n7zpz0n5lvlnbya8gb3q46bmpqf1p"))

(define rust-crypto-common-0.1.6
  (crate-source "crypto-common" "0.1.6"
                "1cvby95a6xg7kxdz5ln3rl9xh66nz66w46mm3g56ri1z5x815yqv"))

(define rust-crypto-common-0.1.7
  (crate-source "crypto-common" "0.1.7"
                "02nn2rhfy7kvdkdjl457q2z0mklcvj9h662xrq6dzhfialh2kj3q"))

(define rust-crypto-common-0.2.1
  (crate-source "crypto-common" "0.2.1"
                "041p8bs680hrg6rhicfifn19cfvybq9aya5i4i0k08d9byqpnwkp"))

(define rust-crypto-primes-0.7.0-pre.6
  (crate-source "crypto-primes" "0.7.0-pre.6"
                "10p4jn8r7nhn0pjqd49r43kzp6v2g9052cafn8014i7rh6i9i777"))

(define rust-crypto-secretbox-0.1.1
  (crate-source "crypto_secretbox" "0.1.1"
                "1qa1w5s8dbyb88269zrmvbnillqahz394pl07bsds6gpmn3wzmmr"))

(define rust-csscolorparser-0.6.2
  (crate-source "csscolorparser" "0.6.2"
                "1gxh11hajx96mf5sd0az6mfsxdryfqvcfcphny3yfbfscqq7sapb"))

(define rust-csv-1.3.1
  (crate-source "csv" "1.3.1"
                "1bzxgbbhy27flcyafxbj7f1hbn7b8wac04ijfgj34ry9m61lip5c"))

(define rust-csv-1.4.0
  (crate-source "csv" "1.4.0"
                "0f7r2ip0rbi7k377c3xmsh9xd69sillffhpfmbgnvz3yrxl9vkaj"))

(define rust-csv-core-0.1.12
  (crate-source "csv-core" "0.1.12"
                "0gfrjjlfagarhyclxrqv6b14iaxgvgc8kmwwdvw08racvaqg60kx"))

(define rust-csv-core-0.1.13
  (crate-source "csv-core" "0.1.13"
                "10lppd3fdb1i5npgx9xqjs5mjmy2qbdi8n16i48lg03ak4k3qjkh"))

(define rust-ctor-0.4.3
  (crate-source "ctor" "0.4.3"
                "19p88hk42pyj9gyp29d57gfdh4y7sq0mg9x9glayc788yl1fh2gc"))

(define rust-ctor-proc-macro-0.0.6
  (crate-source "ctor-proc-macro" "0.0.6"
                "1hl2cxpv92322sqq972w257dc5d1dz6gqsnjx7c4bh1xw7vim4z2"))

(define rust-ctr-0.9.2
  (crate-source "ctr" "0.9.2"
                "0d88b73waamgpfjdml78icxz45d95q7vi2aqa604b0visqdfws83"
                #:snippet '(delete-file-recursively "tests")))

(define rust-ctrlc-3.5.0
  (crate-source "ctrlc" "3.5.0"
                "1wy41p6lskx853xph4sb5lahwfbqvax2rs064f74kwdj2c55s748"))

(define rust-ctrlc-3.5.2
  (crate-source "ctrlc" "3.5.2"
                "0qh1lvlr6k58dliqllx1n7mjfwp1mzr607bks3r9m0a5msrgmcg0"))

(define rust-ctutils-0.3.2
  (crate-source "ctutils" "0.3.2"
                "1r44xi51627myf0qni0d4715k33dgymkfvwsgzzspj731gcmx3km"))

(define rust-curl-0.4.49
  (crate-source "curl" "0.4.49"
                "1g7dcrh4mwkn2q0iiga7vc8i68pd5jdby5aparpa6yxqs1nkpz3r"))

(define rust-curl-sys-0.4.85+curl-8.18.0
  (crate-source "curl-sys" "0.4.85+curl-8.18.0"
                "1nrzryl8hw1br69bagr774wrv2w8yim9x8zasgv0bk2y5caadvy0"
                #:snippet '(delete-file-recursively "curl")))

(define rust-curve25519-dalek-4.1.3
  (crate-source "curve25519-dalek" "4.1.3"
                "1gmjb9dsknrr8lypmhkyjd67p1arb8mbfamlwxm7vph38my8pywp"))

(define rust-curve25519-dalek-derive-0.1.1
  (crate-source "curve25519-dalek-derive" "0.1.1"
                "1cry71xxrr0mcy5my3fb502cwfxy6822k4pm19cwrilrg7hq4s7l"))

(define rust-darling-0.20.11
  (crate-source "darling" "0.20.11"
                "1vmlphlrlw4f50z16p4bc9p5qwdni1ba95qmxfrrmzs6dh8lczzw"))

(define rust-darling-0.21.3
  (crate-source "darling" "0.21.3"
                "1h281ah78pz05450r71h3gwm2n24hy8yngbz58g426l4j1q37pww"))

(define rust-darling-0.23.0
  (crate-source "darling" "0.23.0"
                "179fj6p6ajw4dnkrik51wjhifxwy02x5zhligyymcb905zd17bi5"))

(define rust-darling-core-0.20.11
  (crate-source "darling_core" "0.20.11"
                "0bj1af6xl4ablnqbgn827m43b8fiicgv180749f5cphqdmcvj00d"))

(define rust-darling-core-0.21.3
  (crate-source "darling_core" "0.21.3"
                "193ya45qgac0a4siwghk0bl8im8h89p3cald7kw8ag3yrmg1jiqj"))

(define rust-darling-core-0.23.0
  (crate-source "darling_core" "0.23.0"
                "1c033vrks38vpw8kwgd5w088dsr511kfz55n9db56prkgh7sarcq"))

(define rust-darling-macro-0.20.11
  (crate-source "darling_macro" "0.20.11"
                "1bbfbc2px6sj1pqqq97bgqn6c8xdnb2fmz66f7f40nrqrcybjd7w"))

(define rust-darling-macro-0.21.3
  (crate-source "darling_macro" "0.21.3"
                "10ac85n4lnx3rmf5rw8lijl2c0sbl6ghcpgfmzh0s26ihbghi0yk"))

(define rust-darling-macro-0.23.0
  (crate-source "darling_macro" "0.23.0"
                "13fvzji9xyp304mgq720z5l0xgm54qj68jibwscagkynggn88fdc"))

(define rust-dashmap-5.5.3
  (crate-source "dashmap" "5.5.3"
                "0miqnlxi501vfbv6mw5jbmzgnj0wjrch3p4abvpd59s9v30lg1wp"))

(define rust-dashmap-6.1.0
  (crate-source "dashmap" "6.1.0"
                "1kvnw859xvrqyd1lk89na6797yvl5bri4wi9j0viz2a4j54wqhah"))

(define rust-data-encoding-2.10.0
  (crate-source "data-encoding" "2.10.0"
                "1shzipi8igi058fkx9wfiy6prd7d8rahz1lb7d4idw9nfvrf58fp"))

(define rust-data-encoding-2.6.0
  (crate-source "data-encoding" "2.6.0"
                "1qnn68n4vragxaxlkqcb1r28d3hhj43wch67lm4rpxlw89wnjmp8"))

(define rust-data-encoding-2.9.0
  (crate-source "data-encoding" "2.9.0"
                "0xm46371aw613ghc12ay4vsnn49hpcmcwlijnqy8lbp2bpd308ra"))

(define rust-data-url-0.2.0
  (crate-source "data-url" "0.2.0"
                "19828d6jby17ghi7vr0zia9sy3hlvvjbngrcsllmfh2zfg1kjx4d"))

(define rust-data-url-0.3.2
  (crate-source "data-url" "0.3.2"
                "0xl30jidc8s3kh2z3nvnn1nyzhbq5b2wpiqwzj9gjdrndk50n7my"))

(define rust-dbus-0.9.10
  (crate-source "dbus" "0.9.10"
                "1m252djlnskgb89i2177yf9w6p4nx9475gamc8ryxaz7sxlamcr1"))

(define rust-dbus-secret-service-4.1.0
  (crate-source "dbus-secret-service" "4.1.0"
                "19jgbqb841kbzmfgaqnbbhsc5ijck7fzl3zvgqyyb2bqvyg512vh"))

(define rust-deadpool-0.12.3
  (crate-source "deadpool" "0.12.3"
                "06wvsfyni5f04ia6jczgjnpkq4w91cnjjdz10mpq93gcsv8v3qhb"))

(define rust-deadpool-0.13.0
  (crate-source "deadpool" "0.13.0"
                "013fgh993z2pmlmg6bb388mr2hjxi8g039plwnp2a9xnip5ncd48"))

(define rust-deadpool-runtime-0.1.4
  (crate-source "deadpool-runtime" "0.1.4"
                "0arbchl5j887hcfvjy4gq38d32055s5cf7pkpmwn0lfw3ss6ca89"))

(define rust-deadpool-runtime-0.3.1
  (crate-source "deadpool-runtime" "0.3.1"
                "1bibxhdq77r8kgs56xrgn8jp3rz4rv3kq2aiimxg72yxn4gzcmr6"))

(define rust-decoded-char-0.1.1
  (crate-source "decoded-char" "0.1.1"
                "18v53a28h160a1mfc6m5mcs29ylvna6mcr1wv96f9jm7ivfd2h2l"))

(define rust-deflate64-0.1.10
  (crate-source "deflate64" "0.1.10"
                "012jmx4jrxwdk5d6fbnnxih4zdq9nb0vmjzhqasjkvf5a71qzgr6"))

(define rust-deflate64-0.1.9
  (crate-source "deflate64" "0.1.9"
                "06scix17pa7wzzfsnhkycpcc6s04shs49cdaxx2k1sl0226jnsfs"))

(define rust-delegate-0.13.5
  (crate-source "delegate" "0.13.5"
                "0w2karbb16rrz3f5yj1fhsnpss4vl1ag1i8gn2prgw2bcm0v43kq"))

(define rust-deltae-0.3.2
  (crate-source "deltae" "0.3.2"
                "1d3hw9hpvicl9x0x34jr2ybjk5g5ym1lhbyz6zj31110gq8zaaap"
                #:snippet '(delete-file-recursively "docs")))

(define rust-demand-1.8.2
  (crate-source "demand" "1.8.2"
                "0vzkg5mhwqsrf1hxr0qr33qy04qmriq67h5lfw3ss17ifz632wlh"))

(define rust-deno-error-0.7.3
  (crate-source "deno_error" "0.7.3"
                "1aq720b6fspz0ciddskgrywf4b8cmhx8h5df4hrm1sljxbqx61rh"))

(define rust-deno-error-macro-0.7.3
  (crate-source "deno_error_macro" "0.7.3"
                "1bwfv9ka8s12bs50aznsly9ccyk4z2snb1l85hqxyp38m5h5wmlv"))

(define rust-deno-path-util-0.6.4
  (crate-source "deno_path_util" "0.6.4"
                "0ayprpicxi5cr8c80sicld7nipl9vrxhrnq6i696il7h8f4ykivq"))

(define rust-deno-task-shell-0.29.0
  (crate-source "deno_task_shell" "0.29.0"
                "0ijqjqswjcahnbm6b2njpfdnrzfri6l9pswvn8jw19i6vi198j99"))

(define rust-der-0.6.1
  (crate-source "der" "0.6.1"
                "1pnl3y52m1s6srxpfrfbazf6qilzq8fgksk5dv79nxaybjk6g97i"
                #:snippet '(delete-file-recursively "tests")))

(define rust-der-0.7.10
  (crate-source "der" "0.7.10"
                "1jyxacyxdx6mxbkfw99jz59dzvcd9k17rq01a7xvn1dr6wl87hg7"
                #:snippet '(delete-file-recursively "tests")))

(define rust-der-0.8.0
  (crate-source "der" "0.8.0"
                "06s1pqid080n2fg446akx01vjiq1pafrxrb481q9kiid1dk8kzbi"
                #:snippet '(delete-file-recursively "tests")))

(define rust-der-derive-0.7.3
  (crate-source "der_derive" "0.7.3"
                "065d2wy7zd0dank99hh58l5x7lv50hxnr7j6f3sphlb7i4ihjd40"))

(define rust-der-parser-10.0.0
  (crate-source "der-parser" "10.0.0"
                "19n13gjidjcbj23ps6fww322zx8mz4kfs4cvsd6kqnjx84b51nh7"))

(define rust-deranged-0.3.11
  (crate-source "deranged" "0.3.11"
                "1d1ibqqnr5qdrpw8rclwrf1myn3wf0dygl04idf4j2s49ah6yaxl"))

(define rust-deranged-0.5.5
  (crate-source "deranged" "0.5.5"
                "11z5939gv2klp1r1lgrp4w5fnlkj18jqqf0h9zxmia3vkrjwpv7c"))

(define rust-deranged-0.5.6
  (crate-source "deranged" "0.5.6"
                "1i48p5l878bw4qzi1wz43lrq3jvplhpdzfxvjg0x3qn2janwagfc"))

(define rust-deranged-0.5.8
  (crate-source "deranged" "0.5.8"
                "0711df3w16vx80k55ivkwzwswziinj4dz05xci3rvmn15g615n3w"))

(define rust-derivative-2.2.0
  (crate-source "derivative" "2.2.0"
                "02vpb81wisk2zh1d5f44szzxamzinqgq2k8ydrfjj2wwkrgdvhzw"))

(define rust-derive-arbitrary-1.3.2
  (crate-source "derive_arbitrary" "1.3.2"
                "04bnd985frl81r5sgixgpvncnnj1bfpfnd7qvdx1aahnqi9pbrv7"))

(define rust-derive-arbitrary-1.4.1
  (crate-source "derive_arbitrary" "1.4.1"
                "000839h4mbgs65x1f8540kbjk2ifw68c4d8r5b9f7q0jv4d2qm1h"))

(define rust-derive-arbitrary-1.4.2
  (crate-source "derive_arbitrary" "1.4.2"
                "0annkmfwfavd978vwwrxvrpykjfdnc3w6q1ln3j7kyfg5pc7nmhy"))

(define rust-derive-builder-0.20.2
  (crate-source "derive_builder" "0.20.2"
                "0is9z7v3kznziqsxa5jqji3ja6ay9wzravppzhcaczwbx84znzah"))

(define rust-derive-builder-core-0.20.2
  (crate-source "derive_builder_core" "0.20.2"
                "1s640r6q46c2iiz25sgvxw3lk6b6v5y8hwylng7kas2d09xwynrd"))

(define rust-derive-builder-macro-0.20.2
  (crate-source "derive_builder_macro" "0.20.2"
                "0g1zznpqrmvjlp2w7p0jzsjvpmw5rvdag0rfyypjhnadpzib0qxb"))

(define rust-derive-more-2.1.1
  (crate-source "derive_more" "2.1.1"
                "0d5i10l4aff744jw7v4n8g6cv15rjk5mp0f1z522pc2nj7jfjlfp"))

(define rust-derive-more-impl-2.1.1
  (crate-source "derive_more-impl" "2.1.1"
                "1jwdp836vymp35d7mfvvalplkdgk2683nv3zjlx65n1194k9g6kr"))

(define rust-derive-new-0.5.9
  (crate-source "derive-new" "0.5.9"
                "0d9m5kcj1rdmdjqfgj7rxxhdzx0as7p4rp1mjx5j6w5dl2f3461l"))

(define rust-deunicode-1.6.2
  gnu:package:rust-deunicode-1)

(define rust-devicons-0.6.12
  (crate-source "devicons" "0.6.12"
                "0jwh0g72rfkpbsm16rxb47y3ylmr47wwx3cmbbflzkrhygi4f3l3"))

(define rust-dialoguer-0.12.0
  (crate-source "dialoguer" "0.12.0"
                "15mdq2cp838yiq9fs1jkhvskixvlqz5p8f8dipkn88xz06sh9w95"))

(define rust-diff-0.1.13
  (crate-source "diff" "0.1.13"
                "1j0nzjxci2zqx63hdcihkp0a4dkdmzxd7my4m7zk6cjyfy34j9an"))

(define rust-difflib-0.4.0
  (crate-source "difflib" "0.4.0"
                "1s7byq4d7jgf2hcp2lcqxi2piqwl8xqlharfbi8kf90n8csy7131"))

(define rust-digest-0.10.7
  (crate-source "digest" "0.10.7"
                "14p2n6ih29x81akj097lvz7wi9b6b9hvls0lwrv7b6xwyy0s5ncy"))

(define rust-digest-0.11.1
  (crate-source "digest" "0.11.1"
                "0hvjkm8583wf5y1c9s8ajdkpi5cv65lwq55w2vhv7dncfsk46mr8"
                #:snippet '(delete-file-recursively "tests")))

(define rust-directories-6.0.0
  (crate-source "directories" "6.0.0"
                "0zgy2w088v8w865c11dmc3dih899fgrhvrfp7g83h6v6ai60kx8n"))

(define rust-dirs-6.0.0
  (crate-source "dirs" "6.0.0"
                "0knfikii29761g22pwfrb8d0nqpbgw77sni9h2224haisyaams63"))

(define rust-dirs-sys-0.5.0
  (crate-source "dirs-sys" "0.5.0"
                "1aqzpgq6ampza6v012gm2dppx9k35cdycbj54808ksbys9k366p0"))

(define rust-dispatch-0.2.0
  (crate-source "dispatch" "0.2.0"
                "0fwjr9b7582ic5689zxj8lf7zl94iklhlns3yivrnv8c9fxr635x"))

(define rust-dispatch2-0.3.0
  (crate-source "dispatch2" "0.3.0"
                "1v1ak9w0s8z1g13x4mj2y5im9wmck0i2vf8f8wc9l1n6lqi9z849"))

(define rust-displaydoc-0.2.5
  (crate-source "displaydoc" "0.2.5"
                "1q0alair462j21iiqwrr21iabkfnb13d6x5w95lkdg21q2xrqdlp"))

(define rust-dlmalloc-0.2.12
  (crate-source "dlmalloc" "0.2.12"
                "05psljq6qzh8ld1hcfjlsaf0nwmpb3497mmhqydljki7jvlx4f37"))

(define rust-dlv-list-0.5.2
  (crate-source "dlv-list" "0.5.2"
                "0pqvrinxzdz7bpy4a3p450h8krns3bd0mc3w0qqvm03l2kskj824"))

(define rust-doc-comment-0.3.3
  (crate-source "doc-comment" "0.3.3"
                "043sprsf3wl926zmck1bm7gw0jq50mb76lkpk49vasfr6ax1p97y"))

(define rust-doc-comment-0.3.4
  (crate-source "doc-comment" "0.3.4"
                "1j8jbrw8335hciwn3h2idkfc3kmx3pfn0sxcwjw1m8lmn6w5a2bq"))

(define rust-document-features-0.2.12
  (crate-source "document-features" "0.2.12"
                "0qcgpialq3zgvjmsvar9n6v10rfbv6mk6ajl46dd4pj5hn3aif6l"))

(define rust-dotenvy-0.15.7
  (crate-source "dotenvy" "0.15.7"
                "16s3n973n5aqym02692i1npb079n5mb0fwql42ikmwn8wnrrbbqs"))

(define rust-downcast-rs-1.2.1
  (crate-source "downcast-rs" "1.2.1"
                "1lmrq383d1yszp7mg5i7i56b17x2lnn3kb91jwsq0zykvg2jbcvm"))

(define rust-dtor-0.0.6
  (crate-source "dtor" "0.0.6"
                "1a1k0rbvx6sbwjhf0bm1mfmy6c7vmdqm3w2xwbl2aq44sqmdzjwp"))

(define rust-dtor-proc-macro-0.0.5
  (crate-source "dtor-proc-macro" "0.0.5"
                "0m8hgbs9p3ay96aq8mlhghdvk8xgwg2pbx7p7kah0b01z4gy8m3l"))

(define rust-duct-0.13.7
  (crate-source "duct" "0.13.7"
                "174jk13rlvfgypha4f3l27mzzyc0ci7zginh5hjn6jr2s4c5gaz4"))

(define rust-duct-1.1.1
  (crate-source "duct" "1.1.1"
                "11567ygq1g0n8glqxax2qf0ald4hhh5i7gm11cd4w29xq30fjrky"))

(define rust-dunce-1.0.5
  (crate-source "dunce" "1.0.5"
                "04y8wwv3vvcqaqmqzssi6k0ii9gs6fpz96j5w9nky2ccsl23axwj"))

(define rust-dyn-clone-1.0.19
  (crate-source "dyn-clone" "1.0.19"
                "01ahm5abl20480v48nxy4ffyx80cs6263q9zf0gnrxpvm6w8yyhw"))

(define rust-dyn-clone-1.0.20
  (crate-source "dyn-clone" "1.0.20"
                "0m956cxcg8v2n8kmz6xs5zl13k2fak3zkapzfzzp7pxih6hix26h"))

(define rust-ecdsa-0.14.8
  (crate-source "ecdsa" "0.14.8"
                "0p1wxap2s6jm06y2w3cal8dkz6p9223ir9wws70rgx8h929h2cs1"))

(define rust-ecdsa-0.16.9
  (crate-source "ecdsa" "0.16.9"
                "1jhb0bcbkaz4001sdmfyv8ajrv8a1cg7z7aa5myrd4jjbhmz69zf"))

(define rust-ed25519-2.2.3
  (crate-source "ed25519" "2.2.3"
                "0lydzdf26zbn82g7xfczcac9d7mzm3qgx934ijjrd5hjpjx32m8i"
                #:snippet '(delete-file-recursively "tests")))

(define rust-ed25519-dalek-2.2.0
  (crate-source "ed25519-dalek" "2.2.0"
                "1agcwij1z687hg26ngzwhnmpz29b2w56m8z1ap3pvrnfh709drvh"
                #:snippet '(for-each delete-file-recursively '("docs" "tests"))))

(define rust-either-1.13.0
  (crate-source "either" "1.13.0"
                "1w2c1mybrd7vljyxk77y9f4w9dyjrmp3yp82mk7bcm8848fazcb0"))

(define rust-either-1.15.0
  (crate-source "either" "1.15.0"
                "069p1fknsmzn9llaizh77kip0pqmcwpdsykv2x30xpjyija5gis8"))

(define rust-elliptic-curve-0.12.3
  (crate-source "elliptic-curve" "0.12.3"
                "1lwi108mh6drw5nzqzlz7ighdba5qxdg5vmwwnw1j2ihnn58ifz7"
                #:snippet '(delete-file-recursively "tests")))

(define rust-elliptic-curve-0.13.8
  (crate-source "elliptic-curve" "0.13.8"
                "0ixx4brgnzi61z29r3g1606nh2za88hzyz8c5r3p6ydzhqq09rmm"
                #:snippet '(delete-file-recursively "tests")))

(define rust-elsa-1.11.2
  (crate-source "elsa" "1.11.2"
                "0vhqa8ijb32kgj09vr392b1j0627b8n0il5pxd8n89d7av337gws"))

(define rust-encode-unicode-0.3.6
  (crate-source "encode_unicode" "0.3.6"
                "07w3vzrhxh9lpjgsg2y5bwzfar2aq35mdznvcp3zjl0ssj7d4mx3"))

(define rust-encode-unicode-1.0.0
  (crate-source "encode_unicode" "1.0.0"
                "1h5j7j7byi289by63s3w4a8b3g6l5ccdrws7a67nn07vdxj77ail"))

(define rust-encoding-rs-0.8.35
  (crate-source "encoding_rs" "0.8.35"
                "1wv64xdrr9v37rqqdjsyb8l8wzlcbab80ryxhrszvnj59wy0y0vm"))

(define rust-encoding-rs-io-0.1.7
  (crate-source "encoding_rs_io" "0.1.7"
                "10ra4l688cdadd8h1lsbahld1zbywnnqv68366mbhamn3xjwbhqw"))

(define rust-endi-1.1.0
  (crate-source "endi" "1.1.0"
                "1gxp388g2zzbncp3rdn60wxkr49xbhhx94nl9p4a6c41w4ma7n53"))

(define rust-endi-1.1.1
  (crate-source "endi" "1.1.1"
                "16a0076dx41vgrzzimm9clcym77h732czqjiajanmzvd1i1y5dv6"))

(define rust-endian-type-0.1.2
  (crate-source "endian-type" "0.1.2"
                "0bbh88zaig1jfqrm7w3gx0pz81kw2jakk3055vbgapw3dmk08ky3"))

(define rust-enum-as-inner-0.6.1
  (crate-source "enum-as-inner" "0.6.1"
                "1g3cywc65d9w974l2xy86ij13njss3qjc7b0kfbzbws9qrjs5rm1"))

(define rust-enum-dispatch-0.3.13
  (crate-source "enum_dispatch" "0.3.13"
                "1kby2jz173ggg7wk41vjsskmkdyx7749ll8lhqhv6mb5qqmww65a"))

(define rust-enum-map-2.7.3
  (crate-source "enum-map" "2.7.3"
                "1sgjgl4mmz93jdkfdsmapc3dmaq8gddagw9s0fd501w2vyzz6rk8"))

(define rust-enum-map-derive-0.17.0
  (crate-source "enum-map-derive" "0.17.0"
                "1sv4mb343rsz4lc3rh7cyn0pdhf7fk18k1dgq8kfn5i5x7gwz0pj"))

(define rust-enumflags2-0.7.12
  (crate-source "enumflags2" "0.7.12"
                "1vzcskg4dca2jiflsfx1p9yw1fvgzcakcs7cpip0agl51ilgf9qh"))

(define rust-enumflags2-derive-0.7.12
  (crate-source "enumflags2_derive" "0.7.12"
                "09rqffacafl1b83ir55hrah9gza0x7pzjn6lr6jm76fzix6qmiv7"))

(define rust-env-filter-0.1.3
  (crate-source "env_filter" "0.1.3"
                "1l4p6f845cylripc3zkxa0lklk8rn2q86fqm522p6l2cknjhavhq"))

(define rust-env-filter-0.1.4
  (crate-source "env_filter" "0.1.4"
                "1qk8yn4lsqzxsz025kf4kaabika6aidykqih3c2p1jjms9cw5wqv"))

(define rust-env-home-0.1.0
  (crate-source "env_home" "0.1.0"
                "1zn08mk95rjh97831rky1n944k024qrwjhbcgb0xv9zhrh94xy67"))

(define rust-env-logger-0.10.2
  (crate-source "env_logger" "0.10.2"
                "1005v71kay9kbz1d5907l0y7vh9qn2fqsp2yfgb8bjvin6m0bm2c"))

(define rust-env-logger-0.11.6
  (crate-source "env_logger" "0.11.6"
                "1q30cqb2dfs3qrs0s30qdmqwi7n2gz4pniwd8a9gvhygwgcf7bnw"))

(define rust-env-logger-0.11.8
  (crate-source "env_logger" "0.11.8"
                "17q6zbjam4wq75fa3m4gvvmv3rj3ch25abwbm84b28a0j3q67j0k"))

(define rust-envmnt-0.10.4
  (crate-source "envmnt" "0.10.4"
                "00am3348qp1v9cdckbsgn88m1n7kx6g7a8xwp34787l7p2i9jffp"
                #:snippet '(delete-file-recursively "docs")))

(define rust-equator-0.4.2
  (crate-source "equator" "0.4.2"
                "1z760z5r0haxjyakbqxvswrz9mq7c29arrivgq8y1zldhc9v44a7"))

(define rust-equator-macro-0.4.2
  (crate-source "equator-macro" "0.4.2"
                "1cqzx3cqn9rxln3a607xr54wippzff56zs5chqdf3z2bnks3rwj4"))

(define rust-equivalent-1.0.1
  (crate-source "equivalent" "1.0.1"
                "1malmx5f4lkfvqasz319lq6gb3ddg19yzf9s8cykfsgzdmyq0hsl"))

(define rust-equivalent-1.0.2
  (crate-source "equivalent" "1.0.2"
                "03swzqznragy8n0x31lqc78g2af054jwivp7lkrbrc0khz74lyl7"))

(define rust-erased-serde-0.4.10
  (crate-source "erased-serde" "0.4.10"
                "1v1dy16ff8mck2rfqdmwdxl14phlvr8rq0i7yqzxka6ngnhdibfj"))

(define rust-erased-serde-0.4.6
  (crate-source "erased-serde" "0.4.6"
                "1dx5hj16hsl143czwl2g7ymdi1y84lsjyyii2zprzjqzyn3xh170"))

(define rust-erased-serde-0.4.9
  (crate-source "erased-serde" "0.4.9"
                "1wz93jklkg9nchnvq9rkrxjn1bnmh81s4bbhn2r88mk9cn093s49"))

(define rust-errno-0.2.8
  (crate-source "errno" "0.2.8"
                "18cnqgk8r6lq1n5cfy3bryiyz9zkqr10dxj49sa3fkzfamih8fgn"))

(define rust-errno-0.3.10
  (crate-source "errno" "0.3.10"
                "0pgblicz1kjz9wa9m0sghkhh2zw1fhq1mxzj7ndjm746kg5m5n1k"))

(define rust-errno-0.3.13
  (crate-source "errno" "0.3.13"
                "1bd5g3srn66zr3bspac0150bvpg1s7zi6zwhwhlayivciz12m3kp"))

(define rust-errno-0.3.14
  (crate-source "errno" "0.3.14"
                "1szgccmh8vgryqyadg8xd58mnwwicf39zmin3bsn63df2wbbgjir"))

(define rust-errno-0.3.9
  (crate-source "errno" "0.3.9"
                "1fi0m0493maq1jygcf1bya9cymz2pc1mqxj26bdv7yjd37v5qk2k"))

(define rust-errno-dragonfly-0.1.2
  (crate-source "errno-dragonfly" "0.1.2"
                "1grrmcm6q8512hkq5yzch3yv8wafflc2apbmsaabiyk44yqz2s5a"))

(define rust-error-code-3.3.2
  (crate-source "error-code" "3.3.2"
                "0nacxm9xr3s1rwd6fabk3qm89fyglahmbi4m512y0hr8ym6dz8ny"))

(define rust-etcetera-0.10.0
  (crate-source "etcetera" "0.10.0"
                "1rka6bskn93pdhx32xaagr147q95z5bnz7ym5xr85jw00wyv3ir6"))

(define rust-etcetera-0.11.0
  (crate-source "etcetera" "0.11.0"
                "15myc4rl62iah8acdl1sxmrdxb8ci55zbphrv07s55qx3i6wqj6y"))

(define rust-euclid-0.22.11
  (crate-source "euclid" "0.22.11"
                "0j4yb01x9dn5hbbbigd3mwdplv4m29k5drmhmc95lj3yfi5xp75d"))

(define rust-euclid-0.22.13
  (crate-source "euclid" "0.22.13"
                "0qzdj4xicyrsvd4cq6m5ndvfdrvvqrawy799qbaqhzw37r4byqfz"))

(define rust-event-listener-2.5.3
  (crate-source "event-listener" "2.5.3"
                "1q4w3pndc518crld6zsqvvpy9lkzwahp2zgza9kbzmmqh9gif1h2"))

(define rust-event-listener-4.0.3
  (crate-source "event-listener" "4.0.3"
                "0vk4smw1vf871vi76af1zn7w69jg3zmpjddpby2qq91bkg21bck7"))

(define rust-event-listener-5.4.0
  (crate-source "event-listener" "5.4.0"
                "1bii2gn3vaa33s0gr2zph7cagiq0ppcfxcxabs24ri9z9kgar4il"))

(define rust-event-listener-5.4.1
  (crate-source "event-listener" "5.4.1"
                "1asnp3agbr8shcl001yd935m167ammyi8hnvl0q1ycajryn6cfz1"))

(define rust-event-listener-strategy-0.5.4
  (crate-source "event-listener-strategy" "0.5.4"
                "14rv18av8s7n8yixg38bxp5vg2qs394rl1w052by5npzmbgz7scb"))

(define rust-exec-0.3.1
  (crate-source "exec" "0.3.1"
                "0596cw844vw1aw5saawg13av25mywhfqx195q2zp325sihr70sw8"))

(define rust-expr-lang-1.1.0
  (crate-source "expr-lang" "1.1.0"
                "0acw9flhfks5c6zp6m6p8ii62fkbr6l6phjm2hrl83cbw9a0yilk"))

(define rust-exr-1.74.0
  (crate-source "exr" "1.74.0"
                "1gk3cc2qkfm0jqw4v1d7g4c356k9iz583bq17iiwp8kalm1y0023"))

(define rust-eyre-0.6.12
  (crate-source "eyre" "0.6.12"
                "1v1a3vb9gs5zkwp4jzkcfnpg0gvyp4ifydzx37f4qy14kzcibnbw"))

(define rust-fake-4.4.0
  (crate-source "fake" "4.4.0"
                "1s3w36c741yj5pyfgr75j7zzq6d1pn3c38gd2hfbbfkgncp91c7j"))

(define rust-fallible-iterator-0.3.0
  (crate-source "fallible-iterator" "0.3.0"
                "0ja6l56yka5vn4y4pk6hn88z0bpny7a8k1919aqjzp0j1yhy9k1a"))

(define rust-fallible-streaming-iterator-0.1.9
  (crate-source "fallible-streaming-iterator" "0.1.9"
                "0nj6j26p71bjy8h42x6jahx1hn0ng6mc2miwpgwnp8vnwqf4jq3k"))

(define rust-fancy-regex-0.11.0
  (crate-source "fancy-regex" "0.11.0"
                "18j0mmzfycibhxhhhfja00dxd1vf8x5c28lbry224574h037qpxr"))

(define rust-fancy-regex-0.16.2
  (crate-source "fancy-regex" "0.16.2"
                "0vy4c012f82xcg3gs068mq110zhsrnajh58fmq1jxr7vaijhb2wr"))

(define rust-fast-srgb8-1.0.0
  (crate-source "fast-srgb8" "1.0.0"
                "18g6xwwh4gnkyx1352hnvwagpv0n4y98yp2llm8vyvwxh487abnx"))

(define rust-fast-strip-ansi-0.11.0
  (crate-source "fast-strip-ansi" "0.11.0"
                "1v0xnfk2cq49dv78k6l8bz3849nihasvc9v25gy2ns49zrmjsp8h"))

(define rust-fast-strip-ansi-0.13.1
  (crate-source "fast-strip-ansi" "0.13.1"
                "1b5qnam1xjss8bsy45510njms99f00x1fx4ck27zaq3i1byny263"))

(define rust-faster-hex-0.10.0
  (crate-source "faster-hex" "0.10.0"
                "0wzvv4a1czxfxmh99cza2y0jps97hm3k1j6r6cs816qp5wnsw8vj"))

(define rust-fastrand-1.9.0
  (crate-source "fastrand" "1.9.0"
                "1gh12m56265ihdbzh46bhh0jf74i197wm51jg1cw75q7ggi96475"))

(define rust-fastrand-2.1.1
  (crate-source "fastrand" "2.1.1"
                "19nyzdq3ha4g173364y2wijmd6jlyms8qx40daqkxsnl458jmh78"))

(define rust-fastrand-2.3.0
  (crate-source "fastrand" "2.3.0"
                "1ghiahsw1jd68df895cy5h3gzwk30hndidn3b682zmshpgmrx41p"))

(define rust-faststr-0.2.34
  (crate-source "faststr" "0.2.34"
                "04r1031xq0gf97i9zr6amdsbpxy8d4rznfir3jk0ji00496x99qw"))

(define rust-fax-0.2.6
  (crate-source "fax" "0.2.6"
                "1ax0jmvsszxd03hj6ga1kyl7gaqcfw0akg2wf0q6gk9pizaffpgh"))

(define rust-fax-derive-0.2.0
  (crate-source "fax_derive" "0.2.0"
                "0zap434zz4xvi5rnysmwzzivig593b4ng15vwzwl7js2nw7s3b50"))

(define rust-fd-lock-4.0.4
  (crate-source "fd-lock" "4.0.4"
                "0y5a22zaqns06slndm64gjdx983i6b4l4ks895rxznnn4bv2zs8c"))

(define rust-fdeflate-0.3.7
  (crate-source "fdeflate" "0.3.7"
                "130ga18vyxbb5idbgi07njymdaavvk6j08yh1dfarm294ssm6s0y"
                #:snippet '(delete-file-recursively "tests")))

(define rust-fdlimit-0.3.0
  (crate-source "fdlimit" "0.3.0"
                "1rbz4wpf6a2csjfwxlv2hg22jiq8xaxmy71mczpxjwzgqbdzg0p1"))

(define rust-fern-0.7.1
  (crate-source "fern" "0.7.1"
                "0a9v59vcq2fgd6bwgbfl7q6b0zzgxn85y6g384z728wvf1gih5j3"
                #:snippet '(delete-file-recursively "examples")))

(define rust-ff-0.12.1
  (crate-source "ff" "0.12.1"
                "0q3imz4m3dj2cy182i20wa8kbclgj13ddfngqb2miicc6cjzq4yh"))

(define rust-ff-0.13.1
  (crate-source "ff" "0.13.1"
                "14v3bc6q24gbcjnxjfbq2dddgf4as2z2gd4mj35gjlrncpxhpdf0"))

(define rust-fiat-crypto-0.2.9
  (crate-source "fiat-crypto" "0.2.9"
                "07c1vknddv3ak7w89n85ik0g34nzzpms6yb845vrjnv9m4csbpi8"))

(define rust-file-id-0.2.3
  (crate-source "file-id" "0.2.3"
                "1s96rjij7gdbs4j70k1xjfqfr1zi1wbxkpaff4a89ibdgdinmz71"))

(define rust-file-url-0.2.7
  (crate-source "file_url" "0.2.7"
                "117s73ymy90awhiayp9cb9sga5npfkf0hm5ilm4s41aaa6mpmlw1"))

(define rust-filedescriptor-0.8.3
  (crate-source "filedescriptor" "0.8.3"
                "0bb8qqa9h9sj2mzf09yqxn260qkcqvmhmyrmdjvyxcn94knmh1z4"))

(define rust-filetime-0.2.26
  (crate-source "filetime" "0.2.26"
                "1vb3vz83saxr084wjf2032hspx7wfc5ggggnhc15i9kg3g6ha1dw"))

(define rust-filetime-0.2.27
  (crate-source "filetime" "0.2.27"
                "1nspbkm1d1km7xfljcbl565swqxrihqyin8bqppig2gf3qal927r"))

(define rust-filetime-creation-0.2.0
  (crate-source "filetime_creation" "0.2.0"
                "0prsxylygvwwmycf5jdnwd258ck53iv8800cbgg5kraham3msny2"))

(define rust-find-crate-0.6.3
  (crate-source "find-crate" "0.6.3"
                "1ljpkh11gj7940xwz47xjhsvfbl93c2q0ql7l2v0w77amjx8paar"))

(define rust-find-msvc-tools-0.1.5
  (crate-source "find-msvc-tools" "0.1.5"
                "0i1ql02y37bc7xywkqz10kx002vpz864vc4qq88h1jam190pcc1s"))

(define rust-find-msvc-tools-0.1.8
  (crate-source "find-msvc-tools" "0.1.8"
                "1nv8hn78xphg04l6w7iq1v8lsmmqx6ripbig18qn92m9r2yb14c5"))

(define rust-find-msvc-tools-0.1.9
  (crate-source "find-msvc-tools" "0.1.9"
                "10nmi0qdskq6l7zwxw5g56xny7hb624iki1c39d907qmfh3vrbjv"))

(define rust-finl-unicode-1.4.0
  (crate-source "finl_unicode" "1.4.0"
                "1md4j32sa8g6y7q9yphpslhhjdjxig1bczkjp8mxccz5lv1xsi4q"))

(define rust-fixedbitset-0.4.2
  (crate-source "fixedbitset" "0.4.2"
                "101v41amgv5n9h4hcghvrbfk5vrncx1jwm35rn5szv4rk55i7rqc"))

(define rust-fixedbitset-0.5.7
  (crate-source "fixedbitset" "0.5.7"
                "16fd3v9d2cms2vddf9xhlm56sz4j0zgrk3d2h6v1l7hx760lwrqx"))

(define rust-flagset-0.4.7
  (crate-source "flagset" "0.4.7"
                "1zplx30g76kl5la3ayl9ns5p3diqd9zphbcggqcm4nm7411q5b5p"))

(define rust-flate2-1.0.34
  (crate-source "flate2" "1.0.34"
                "1w1nf2ap4q1sq1v6v951011wcvljk449ap7q7jnnjf8hvjs8kdd1"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flate2-1.0.35
  (crate-source "flate2" "1.0.35"
                "0z6h0wa095wncpfngx75wyhyjnqwld7wax401gsvnzjhzgdbydn9"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flate2-1.1.4
  (crate-source "flate2" "1.1.4"
                "1a8a3pk2r2dxays4ikc47ygydhpd1dcxlgqdi3r9kiiq9rb4wnnw"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flate2-1.1.5
  (crate-source "flate2" "1.1.5"
                "1yrvxgxyg7mzksmmcd9i7vc3023kbv3zhdsf8mkjm8c5ivfkxqxz"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flate2-1.1.8
  (crate-source "flate2" "1.1.8"
                "0sgkq8z9ldz06qxl704sm9akfy2r70zp1ixi4mghl2cqbd3dcxdk"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flate2-1.1.9
  (crate-source "flate2" "1.1.9"
                "0g2pb7cxnzcbzrj8bw4v6gpqqp21aycmf6d84rzb6j748qkvlgw4"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-flexi-logger-0.31.8
  (crate-source "flexi_logger" "0.31.8"
                "0wi6wjcgcwg43k7phkxk0jnzvcx1sic9mm3h48186klvpbfzx9xf"))

(define rust-flickzeug-0.5.1
  (crate-source "flickzeug" "0.5.1"
                "036kznb042k03qjph393xf0irm6x3p5zr0c62bxi3mshg4fcann9"))

(define rust-float-cmp-0.10.0
  (crate-source "float-cmp" "0.10.0"
                "1n760i3nxd2x0zc7fkxkg3vhvdyfbvzngna006cl9s9jacaz775h"))

(define rust-float-cmp-0.9.0
  (crate-source "float-cmp" "0.9.0"
                "1i799ksbq7fj9rm9m82g1yqgm6xi3jnrmylddmqknmksajylpplq"))

(define rust-fluent-0.16.1
  (crate-source "fluent" "0.16.1"
                "0njmdpwz52yjzyp55iik9k6vrixqiy7190d98pk0rgdy0x3n6x5v"))

(define rust-fluent-bundle-0.15.3
  (crate-source "fluent-bundle" "0.15.3"
                "14zl0cjn361is69pb1zry4k2zzh5nzsfv0iz05wccl00x0ga5q3z"))

(define rust-fluent-langneg-0.13.1
  (crate-source "fluent-langneg" "0.13.1"
                "1c78jl8lpwg5hdg589qbn3m9ls6mzqxnyrvi5llfibhb8mcvxsvy"))

(define rust-fluent-syntax-0.11.1
  (crate-source "fluent-syntax" "0.11.1"
                "0gd3cdvsx9ymbb8hijcsc9wyf8h1pbcbpsafg4ldba56ji30qlra"))

(define rust-fnv-1.0.7
  (crate-source "fnv" "1.0.7"
                "1hc2mcqha06aibcaza94vbi81j6pr9a1bbxrxjfhc91zin8yr7iz"))

(define rust-foldhash-0.1.3
  (crate-source "foldhash" "0.1.3"
                "18in1a8mjcg43pfrdkhwzr0w988zb2bmb6sqwi07snjlkhvcc7pq"))

(define rust-foldhash-0.1.5
  (crate-source "foldhash" "0.1.5"
                "1wisr1xlc2bj7hk4rgkcjkz3j2x4dhd1h9lwk7mj8p71qpdgbi6r"))

(define rust-foldhash-0.2.0
  (crate-source "foldhash" "0.2.0"
                "1nvgylb099s11xpfm1kn2wcsql080nqmnhj1l25bp3r2b35j9kkp"))

(define rust-fontconfig-parser-0.5.8
  (crate-source "fontconfig-parser" "0.5.8"
                "0ijnbzg31sl6v49g7q2l7sl76hjj8z0hvlsz77cdvm029vi77ixv"))

(define rust-fontdb-0.12.0
  (crate-source "fontdb" "0.12.0"
                "01lw1sqnrsznpr0lni9fayf0h2x7f151aij3203sywiajkvvw87z"))

(define rust-fontdb-0.23.0
  (crate-source "fontdb" "0.23.0"
                "0199vry9x8zn9ix4x4rqvv53dy2ryhy68l53jwr580hj7ndphzj5"
                #:snippet '(delete-file-recursively "tests")))

(define rust-foreign-types-0.3.2
  (crate-source "foreign-types" "0.3.2"
                "1cgk0vyd7r45cj769jym4a6s7vwshvd0z4bqrb92q1fwibmkkwzn"))

(define rust-foreign-types-shared-0.1.1
  (crate-source "foreign-types-shared" "0.1.1"
                "0jxgzd04ra4imjv8jgkmdq59kj8fsz6w4zxsbmlai34h26225c00"))

(define rust-form-urlencoded-1.2.1
  (crate-source "form_urlencoded" "1.2.1"
                "0milh8x7nl4f450s3ddhg57a3flcv6yq8hlkyk6fyr3mcb128dp1"))

(define rust-form-urlencoded-1.2.2
  (crate-source "form_urlencoded" "1.2.2"
                "1kqzb2qn608rxl3dws04zahcklpplkd5r1vpabwga5l50d2v4k6b"))

(define rust-fs-err-3.1.3
  (crate-source "fs-err" "3.1.3"
                "1lj52ykncwzys3hh277ky81zw0c5z4jan21mlildb28xryr95m3a"))

(define rust-fs-err-3.3.0
  (crate-source "fs-err" "3.3.0"
                "1h08mdjhdv3c48j3m32kj487rk6lwv3f5j6jrw1h14pwvd9f1zbk"))

(define rust-fs-extra-1.3.0
  (crate-source "fs_extra" "1.3.0"
                "075i25z70j2mz9r7i9p9r521y8xdj81q7skslyb7zhqnnw33fw22"))

(define rust-fs2-0.4.3
  (crate-source "fs2" "0.4.3"
                "04v2hwk7035c088f19mfl5b1lz84gnvv2hv6m935n0hmirszqr4m"))

(define rust-fs4-0.13.1
  (crate-source "fs4" "0.13.1"
                "1m0y2kmwzifkrivw7gjav0km5s9agaiv324yrq424rgpi15y6h46"))

(define rust-fsevent-sys-4.1.0
  (crate-source "fsevent-sys" "4.1.0"
                "1liz67v8b0gcs8r31vxkvm2jzgl9p14i78yfqx81c8sdv817mvkn"))

(define rust-fsio-0.1.3
  (crate-source "fsio" "0.1.3"
                "1qs9i8blmbaxjl3csibn5sf0w27qf8dz2sgamvqz8fgpamr0izf1"
                #:snippet '(delete-file-recursively "docs")))

(define rust-fsio-0.4.1
  (crate-source "fsio" "0.4.1"
                "1ci5ixcc4z7ik2kxwal8a9gjgfv7d1wb91lrnyrb81baxcb4z57l"))

(define rust-fslock-0.2.1
  (crate-source "fslock" "0.2.1"
                "1yrv9j44k3njzpnh8m2jc0gr3hklzyzwfj3gmsdklbi76n4jnh84"))

(define rust-fuchsia-cprng-0.1.1
  (crate-source "fuchsia-cprng" "0.1.1"
                "1fnkqrbz7ixxzsb04bsz9p0zzazanma8znfdqjvh39n14vapfvx0"))

(define rust-funty-2.0.0
  (crate-source "funty" "2.0.0"
                "177w048bm0046qlzvp33ag3ghqkqw4ncpzcm5lq36gxf2lla7mg6"))

(define rust-futures-0.3.31
  (crate-source "futures" "0.3.31"
                "0xh8ddbkm9jy8kc5gbvjp9a4b6rqqxvc8471yb2qaz5wm2qhgg35"))

(define rust-futures-0.3.32
  (crate-source "futures" "0.3.32"
                "0b9q86r5ar18v5xjiyqn7sb8sa32xv98qqnfz779gl7ns7lpw54b"))

(define rust-futures-channel-0.3.31
  (crate-source "futures-channel" "0.3.31"
                "040vpqpqlbk099razq8lyn74m0f161zd0rp36hciqrwcg2zibzrd"))

(define rust-futures-channel-0.3.32
  (crate-source "futures-channel" "0.3.32"
                "07fcyzrmbmh7fh4ainilf1s7gnwvnk07phdq77jkb9fpa2ffifq7"))

(define rust-futures-core-0.3.31
  (crate-source "futures-core" "0.3.31"
                "0gk6yrxgi5ihfanm2y431jadrll00n5ifhnpx090c2f2q1cr1wh5"))

(define rust-futures-core-0.3.32
  (crate-source "futures-core" "0.3.32"
                "07bbvwjbm5g2i330nyr1kcvjapkmdqzl4r6mqv75ivvjaa0m0d3y"))

(define rust-futures-executor-0.3.31
  (crate-source "futures-executor" "0.3.31"
                "17vcci6mdfzx4gbk0wx64chr2f13wwwpvyf3xd5fb1gmjzcx2a0y"))

(define rust-futures-executor-0.3.32
  (crate-source "futures-executor" "0.3.32"
                "17aplz3ns74qn7a04qg7qlgsdx5iwwwkd4jvdfra6hl3h4w9rwms"))

(define rust-futures-io-0.3.31
  (crate-source "futures-io" "0.3.31"
                "1ikmw1yfbgvsychmsihdkwa8a1knank2d9a8dk01mbjar9w1np4y"))

(define rust-futures-io-0.3.32
  (crate-source "futures-io" "0.3.32"
                "063pf5m6vfmyxj74447x8kx9q8zj6m9daamj4hvf49yrg9fs7jyf"))

(define rust-futures-lite-1.13.0
  (crate-source "futures-lite" "1.13.0"
                "1kkbqhaib68nzmys2dc8j9fl2bwzf2s91jfk13lb2q3nwhfdbaa9"))

(define rust-futures-lite-2.6.0
  (crate-source "futures-lite" "2.6.0"
                "0cmmgszlmkwsac9pyw5rfjakmshgx4wmzmlyn6mmjs0jav4axvgm"))

(define rust-futures-lite-2.6.1
  (crate-source "futures-lite" "2.6.1"
                "1ba4dg26sc168vf60b1a23dv1d8rcf3v3ykz2psb7q70kxh113pp"))

(define rust-futures-macro-0.3.31
  (crate-source "futures-macro" "0.3.31"
                "0l1n7kqzwwmgiznn0ywdc5i24z72zvh9q1dwps54mimppi7f6bhn"))

(define rust-futures-macro-0.3.32
  (crate-source "futures-macro" "0.3.32"
                "0ys4b1lk7s0bsj29pv42bxsaavalch35rprp64s964p40c1bfdg8"))

(define rust-futures-sink-0.3.31
  (crate-source "futures-sink" "0.3.31"
                "1xyly6naq6aqm52d5rh236snm08kw8zadydwqz8bip70s6vzlxg5"))

(define rust-futures-sink-0.3.32
  (crate-source "futures-sink" "0.3.32"
                "14q8ml7hn5a6gyy9ri236j28kh0svqmrk4gcg0wh26rkazhm95y3"))

(define rust-futures-task-0.3.31
  (crate-source "futures-task" "0.3.31"
                "124rv4n90f5xwfsm9qw6y99755y021cmi5dhzh253s920z77s3zr"))

(define rust-futures-task-0.3.32
  (crate-source "futures-task" "0.3.32"
                "14s3vqf8llz3kjza33vn4ixg6kwxp61xrysn716h0cwwsnri2xq3"))

(define rust-futures-timer-3.0.3
  (crate-source "futures-timer" "3.0.3"
                "094vw8k37djpbwv74bwf2qb7n6v6ghif4myss6smd6hgyajb127j"))

(define rust-futures-util-0.3.31
  (crate-source "futures-util" "0.3.31"
                "10aa1ar8bgkgbr4wzxlidkqkcxf77gffyj8j7768h831pcaq784z"))

(define rust-futures-util-0.3.32
  (crate-source "futures-util" "0.3.32"
                "1mn60lw5kh32hz9isinjlpw34zx708fk5q1x0m40n6g6jq9a971q"))

(define rust-fuzzy-matcher-0.3.7
  (crate-source "fuzzy-matcher" "0.3.7"
                "153csv8rsk2vxagb68kpmiknvdd3bzqj03x805khckck28rllqal"))

(define rust-generational-arena-0.2.9
  (crate-source "generational-arena" "0.2.9"
                "1rwnfyprjwqafkwdz2irkds5a41jcjb3bsma3djknx4fy2pr8zl7"))

(define rust-generator-0.7.5
  (crate-source "generator" "0.7.5"
                "0knp7cllkf90l4wmfbhmb3c0ha9xn9afrzmphain1d12zy26bhaw"))

(define rust-generic-array-0.14.7
  (crate-source "generic-array" "0.14.7"
                "16lyyrzrljfq424c3n8kfwkqihlimmsg5nhshbbp48np3yjrqr45"))

(define rust-generic-array-1.3.5
  (crate-source "generic-array" "1.3.5"
                "0hl5wfaw49z68k5r856mi098yznwwsz36c0bp4jgxlazm54prxga"))

(define rust-generic-singleton-0.5.1
  (crate-source "generic_singleton" "0.5.1"
                "0wxzjyhjj036dh475kz8xwhb54l3s32i1fgk2k2xm1rrr07xxmdj"))

(define rust-getopts-0.2.24
  (crate-source "getopts" "0.2.24"
                "1pylvsmq7fillnxmd6g58r7igdrlby412q37ws41z39va2ngpr6g"))

(define rust-getrandom-0.2.15
  (crate-source "getrandom" "0.2.15"
                "1mzlnrb3dgyd1fb84gvw10pyr8wdqdl4ry4sr64i1s8an66pqmn4"))

(define rust-getrandom-0.2.16
  (crate-source "getrandom" "0.2.16"
                "14l5aaia20cc6cc08xdlhrzmfcylmrnprwnna20lqf746pqzjprk"))

(define rust-getrandom-0.2.17
  (crate-source "getrandom" "0.2.17"
                "1l2ac6jfj9xhpjjgmcx6s1x89bbnw9x6j9258yy6xjkzpq0bqapz"))

(define rust-getrandom-0.3.3
  (crate-source "getrandom" "0.3.3"
                "1x6jl875zp6b2b6qp9ghc84b0l76bvng2lvm8zfcmwjl7rb5w516"))

(define rust-getrandom-0.3.4
  (crate-source "getrandom" "0.3.4"
                "1zbpvpicry9lrbjmkd4msgj3ihff1q92i334chk7pzf46xffz7c9"))

(define rust-getrandom-0.4.1
  (crate-source "getrandom" "0.4.1"
                "1v7fm84f2jh6x7w3bd2ncl3sw29wnb0rhg7xya1pd30i02cg77hk"))

(define rust-getrandom-0.4.2
  (crate-source "getrandom" "0.4.2"
                "0mb5833hf9pvn9dhvxjgfg5dx0m77g8wavvjdpvpnkp9fil1xr8d"))

(define rust-getset-0.1.6
  (crate-source "getset" "0.1.6"
                "04pr6qj9xf5krk1sqkwpn84zhk4z46y7fj8mjxrx8qbmwh8zrw4w"))

(define rust-ghash-0.5.1
  (crate-source "ghash" "0.5.1"
                "1wbg4vdgzwhkpkclz1g6bs4r5x984w5gnlsj4q5wnafb5hva9n7h"))

(define rust-gif-0.12.0
  (crate-source "gif" "0.12.0"
                "0ibhjyrslfv9qm400gp4hd50v9ibva01j4ab9bwiq1aycy9jayc0"
                #:snippet '(for-each delete-file-recursively '("benches" "tests"))))

(define rust-gif-0.14.1
  (crate-source "gif" "0.14.1"
                "0pn3ldqjk0ng1vbc3r3zqqrnjkn6s3f3ndk96lhhrn0q82l2ppzm"))

(define rust-gimli-0.31.1
  (crate-source "gimli" "0.31.1"
                "0gvqc0ramx8szv76jhfd4dms0zyamvlg4whhiz11j34hh3dqxqh7"))

(define rust-gimli-0.32.3
  (crate-source "gimli" "0.32.3"
                "1iqk5xznimn5bfa8jy4h7pa1dv3c624hzgd2dkz8mpgkiswvjag6"))

(define rust-git2-0.20.4
  (crate-source "git2" "0.20.4"
                "0azykjpk3j6s354z23jkyq3r3pbmlw9ha1zsxkw5cnnpi1h2b23v"))

(define rust-gix-0.78.0
  (crate-source "gix" "0.78.0"
                "05yzb8mvy2pkvymjg7rq4hz41dvygsrz0gdx101y8jj9rqxa0a1l"))

(define rust-gix-0.79.0
  (crate-source "gix" "0.79.0"
                "04c8sh6i55cj85h2hw7f9ra533xi7rgcwka2pw4asdnqwksxwsn6"))

(define rust-gix-actor-0.38.0
  (crate-source "gix-actor" "0.38.0"
                "05bxdm120h8j7vxb548rlz59f0qvlzp8k47595rihima7r1ya35m"))

(define rust-gix-actor-0.39.0
  (crate-source "gix-actor" "0.39.0"
                "09c3qrxwbv43nlb295g086qdzkliagnfq82wjp1qsplj94qg2i0c"))

(define rust-gix-archive-0.27.0
  (crate-source "gix-archive" "0.27.0"
                "1l6wn3m3nrbv1abr9b4fr28090567bbi23lc2fps6ln8bqp1v39q"))

(define rust-gix-attributes-0.30.0
  (crate-source "gix-attributes" "0.30.0"
                "181hqzmdbnrw5b4c1bpvmhw79vxrl0s8r15fbz4bbsz0zq9z0s7q"))

(define rust-gix-attributes-0.30.1
  (crate-source "gix-attributes" "0.30.1"
                "07kj9pmb1n7ca23djpc3a35836bpd2csnq0cpqls3j9m3iddlwly"))

(define rust-gix-bitmap-0.2.15
  (crate-source "gix-bitmap" "0.2.15"
                "0cg5lp3ffdcxgbn5gj5dsdv376l70sspdf0wa9h5hnx7p1hh25ay"))

(define rust-gix-bitmap-0.2.16
  (crate-source "gix-bitmap" "0.2.16"
                "1qj1pxxqb97ja6jdms17b86wcx5f3laadlnha6c6d3k0y1zgr0nr"))

(define rust-gix-blame-0.8.0
  (crate-source "gix-blame" "0.8.0"
                "1232w90bgsaxzaxjykhms6ngw8z97ahmlnsn694g7qvwkbzz02wy"
                #:snippet '(delete-file-recursively "tests")))

(define rust-gix-chunk-0.5.0
  (crate-source "gix-chunk" "0.5.0"
                "0i6z9zghxhbcxaww1l4knk62c30j9d8xa4av24hyslf9mbpidrb3"))

(define rust-gix-chunk-0.6.0
  (crate-source "gix-chunk" "0.6.0"
                "0wfmyzf9pdpbaijpn6c0asqakj21pnpsb74nzs8ilj2lnjdf0kni"))

(define rust-gix-command-0.7.0
  (crate-source "gix-command" "0.7.0"
                "07ann3pzx4nbrlh79973mgnd3pz0k8vqhj6j4v60ll6snxjw2nvl"))

(define rust-gix-command-0.7.1
  (crate-source "gix-command" "0.7.1"
                "0lsr57hhc8k19a8sih548ailc5wdgcppdgvkfwmiwwvqdwn1fqi9"))

(define rust-gix-commitgraph-0.32.0
  (crate-source "gix-commitgraph" "0.32.0"
                "1q2dyzyz60gmkv03az59ilgss1llgqmizxl0lwb4l7d6spja5pfh"))

(define rust-gix-commitgraph-0.33.0
  (crate-source "gix-commitgraph" "0.33.0"
                "19fr0xdz54wdi7rk04wq44xkqhw1ajhza2wbwns11dbq15ajmp7r"))

(define rust-gix-config-0.51.0
  (crate-source "gix-config" "0.51.0"
                "1r6yr6x0i8g4dybja0jpk3qls49abw8ggqqr5qjdz7vqypa3s5cs"))

(define rust-gix-config-0.52.0
  (crate-source "gix-config" "0.52.0"
                "0ksj2ah6y4j1slcwpr7svbdjmh7ayv42mqiww23zdizk0f3qqxyv"))

(define rust-gix-config-value-0.17.0
  (crate-source "gix-config-value" "0.17.0"
                "1spixagjhicvcldyh5i2qbp2ch9fmj8hqxp5bybxrkh1h4cn2csn"))

(define rust-gix-config-value-0.17.1
  (crate-source "gix-config-value" "0.17.1"
                "14kwqwx1w0x03lbfxwj3rrb75x4hbwbvk5d4rd2iynk4qc5k06j4"))

(define rust-gix-credentials-0.35.0
  (crate-source "gix-credentials" "0.35.0"
                "0ii1my024jhqmbxgn58qwjdvbdxgbq2b9amg09dvg70bdfn09vxn"))

(define rust-gix-date-0.13.0
  (crate-source "gix-date" "0.13.0"
                "11znsw5qkp1wqd7d0m4jabpxbdjw3szq9c6064gnf9fss4r3nm8j"))

(define rust-gix-date-0.14.0
  (crate-source "gix-date" "0.14.0"
                "1zd6l0w8pz20nhfpf280vfqs297hydy7fhxlniygx594n8bm2sp6"))

(define rust-gix-diff-0.58.0
  (crate-source "gix-diff" "0.58.0"
                "17y9ap12bvj96p45xw9rry1gqydix9cwl0nfr6zgdny5n9kx7g16"))

(define rust-gix-diff-0.59.0
  (crate-source "gix-diff" "0.59.0"
                "1in621hpj58cwnjmc58i44xa4hi1fhjfi15bhpn6rm5745mjbvpb"))

(define rust-gix-dir-0.20.0
  (crate-source "gix-dir" "0.20.0"
                "0kham5dn72c9bjqbhzvl2819r41x3dzwn27zd0fi961pr7i2jh80"))

(define rust-gix-dir-0.21.0
  (crate-source "gix-dir" "0.21.0"
                "1f2xgjmh5vrjx9af1lqkazrb29y1cxkldp5dl6wx8qd97sf7v2c8"))

(define rust-gix-discover-0.46.0
  (crate-source "gix-discover" "0.46.0"
                "17k3nqddnk7cq57jh4jdbjwhc87gq4p6fxdhy7fn6s0whrxh42wm"))

(define rust-gix-discover-0.47.0
  (crate-source "gix-discover" "0.47.0"
                "0b8mpb08zjfg6xhmlj71pi6cswi92s9kxs5y3rl8l13fay43s44k"))

(define rust-gix-error-0.0.0
  (crate-source "gix-error" "0.0.0"
                "1il29ni05dmw8l7wcyjp4d4m8q4ij4wc1w9c7nd52kzs9p5ckzvx"))

(define rust-gix-error-0.1.0
  (crate-source "gix-error" "0.1.0"
                "1g5w5bhiwc4z2yzj1s8pjvkkrbc3f8c1mz2hfp0jz0kwx487pqwj"))

(define rust-gix-features-0.46.0
  (crate-source "gix-features" "0.46.0"
                "0w3crd9hv43di9c9j5mikh7j9yd22i8hxrc6f34fdi8xw9bpjh3a"))

(define rust-gix-features-0.46.1
  (crate-source "gix-features" "0.46.1"
                "1pavq7n1241f7x26fxr99i6z0jgvvdjp3f6gn01bpqvxjbl5yfm8"))

(define rust-gix-filter-0.25.0
  (crate-source "gix-filter" "0.25.0"
                "1b8q1npldric4fhihcxihmqkrhnhw1f6jrlmi0glxmyd2lll8h3j"))

(define rust-gix-filter-0.26.0
  (crate-source "gix-filter" "0.26.0"
                "10xls9zbyy4r22ak5w1m78k1dgrysq6j180xdns1rapr3l956hh9"))

(define rust-gix-fs-0.19.0
  (crate-source "gix-fs" "0.19.0"
                "16n3ncajnbc1kiash4wn178w7aixzraps86dslhsharv7lbglx5s"))

(define rust-gix-fs-0.19.1
  (crate-source "gix-fs" "0.19.1"
                "0w2r036fpcax0xlsbnr6dn32l12r0g6fxy05a9407vy6wvcd0jyy"))

(define rust-gix-glob-0.24.0
  (crate-source "gix-glob" "0.24.0"
                "1vkb695dwpqjf5p03paqxav78klyf7xw1npxl6pixp60ikc6qgmh"))

(define rust-gix-hash-0.22.0
  (crate-source "gix-hash" "0.22.0"
                "1mkr9id755r96l7i4nri84d949fcscnq2rhw9amx83xxdgm133ib"))

(define rust-gix-hash-0.22.1
  (crate-source "gix-hash" "0.22.1"
                "1sxk0vvy2kvw6w4cxpf2fjwh1bzygkjb8zigigqby4vv5mfx1knq"))

(define rust-gix-hashtable-0.12.0
  (crate-source "gix-hashtable" "0.12.0"
                "1nh185434bhgal3200j213j6yapqvcbm840zv2z0qf86s36yxwaj"))

(define rust-gix-ignore-0.19.0
  (crate-source "gix-ignore" "0.19.0"
                "16fjqx055wjpb36v2jm3m6rab3xam3mcf3vzainjjzi62dydhlw9"))

(define rust-gix-index-0.46.0
  (crate-source "gix-index" "0.46.0"
                "0sj8r1m0pf0gljjrzqpqza9jk3wmz48fcl4wadn93rggchv6n773"))

(define rust-gix-index-0.47.0
  (crate-source "gix-index" "0.47.0"
                "00sarmpzj36arz7cij1v0n45sr6ihya8j6x4x7bpd5m3cvb0wiga"))

(define rust-gix-lock-21.0.0
  (crate-source "gix-lock" "21.0.0"
                "16d5mrq3ah6hcvlaqi03jax85j788amdr7asch2z37gg41i40vg1"))

(define rust-gix-lock-21.0.1
  (crate-source "gix-lock" "21.0.1"
                "0cdy919d9pvrz3gvbwgzwx1zcdx1xsgc5b49l6xpkim7bgq9rq6b"))

(define rust-gix-mailmap-0.30.0
  (crate-source "gix-mailmap" "0.30.0"
                "1p15zaa1lzi2kcizlh92zs2cnl8rrq544nvb0svj09jqrchxavrf"))

(define rust-gix-negotiate-0.26.0
  (crate-source "gix-negotiate" "0.26.0"
                "0zvb4vjay4nhanrsli8y3djbyp54hsw2fz6s024npwb9k3agdpq0"))

(define rust-gix-object-0.55.0
  (crate-source "gix-object" "0.55.0"
                "01j01y6m1x8vr5n639qgviz91v3z3np554h4jzjsr43xjxf70gsd"))

(define rust-gix-object-0.56.0
  (crate-source "gix-object" "0.56.0"
                "0l77k1ks0acsdl8f3sbn0lcamqnn6jp4pk7vsq4gy8i0skx14zi2"))

(define rust-gix-odb-0.75.0
  (crate-source "gix-odb" "0.75.0"
                "0r4qjv86l4lgmf14zgllnvv2xl9vkbpscln4n04yddfs5wnqhn8x"))

(define rust-gix-odb-0.76.0
  (crate-source "gix-odb" "0.76.0"
                "0v0jswfmlxa2sbdpdciz6sf57g4fb5lw5pdcqpq1aribbc8pwkz8"))

(define rust-gix-pack-0.65.0
  (crate-source "gix-pack" "0.65.0"
                "095dxm7zpzjk9lqjjx8a3xx44q162ii0d9n2facsvsmvxdbxni4c"))

(define rust-gix-pack-0.66.0
  (crate-source "gix-pack" "0.66.0"
                "0pndczypaicjd1d5slzlznz5d4xv4i56qahz501gnr0gsma0phnz"))

(define rust-gix-packetline-0.21.0
  (crate-source "gix-packetline" "0.21.0"
                "0gwa03s6yx93r5p7smyj0qwv7g7m5jgnpa8050ww5sa2yfnkncvc"))

(define rust-gix-packetline-0.21.1
  (crate-source "gix-packetline" "0.21.1"
                "0wvh1fgjc92qbpylqcq8d67gr2alaaxhkpp57rjrnbbrxzhrwhi5"))

(define rust-gix-path-0.11.0
  (crate-source "gix-path" "0.11.0"
                "08przbcnslfiz69kf4w1xrrp5b1lzd5y7bvbpjncf65dbiwwvhy7"))

(define rust-gix-path-0.11.1
  (crate-source "gix-path" "0.11.1"
                "11fdd58mw0w330an16x9bpay4h62rs8g74w0xx96m11m7miv2qvi"))

(define rust-gix-pathspec-0.15.0
  (crate-source "gix-pathspec" "0.15.0"
                "08h3h2f20m09hl6b7f6hak7hqx8pka81gvj2a3n9k2sda67gvxix"))

(define rust-gix-pathspec-0.15.1
  (crate-source "gix-pathspec" "0.15.1"
                "1xhyl1jkzj86zh6zn97p48h55m1r4571lgr4py8c39swyliwrx67"))

(define rust-gix-prompt-0.13.0
  (crate-source "gix-prompt" "0.13.0"
                "1xlhlka5c23rh1y95q8ifx15i6m16yglfimzk6fsx94glinm6j3d"))

(define rust-gix-protocol-0.56.0
  (crate-source "gix-protocol" "0.56.0"
                "1hhp1amna9n48y5i56czhzanjfyy6gh6p23pmkv6a2y7n0vhiwjl"))

(define rust-gix-protocol-0.57.0
  (crate-source "gix-protocol" "0.57.0"
                "1jnb2l7nhrqki44azx9kv8lx8d2ks0fm3wcwllr8yzc47v080dm1"))

(define rust-gix-quote-0.6.1
  (crate-source "gix-quote" "0.6.1"
                "0nsc12pv6ajl6jkw7lxw68z5x5drnv5b0va8mn2nlmminw2fq4p9"))

(define rust-gix-quote-0.6.2
  (crate-source "gix-quote" "0.6.2"
                "0mv7qgy955378bf163c1qagn20pb00gsnbph0wlckh4cxkr2zz4n"))

(define rust-gix-ref-0.58.0
  (crate-source "gix-ref" "0.58.0"
                "0rprrx37xys869g3xrhbbrgxbzz2l1wk8ln8rwzzv6dcv7f81xsw"))

(define rust-gix-ref-0.59.0
  (crate-source "gix-ref" "0.59.0"
                "0y2x1abhfz5jq9f0wx03mnl4kyrcswz30vr2lmrfkvv5dpld4by9"))

(define rust-gix-refspec-0.36.0
  (crate-source "gix-refspec" "0.36.0"
                "0qbfij8cf11fwgfhhb4fl2py07rdrj933037abj54y8afw541kk0"))

(define rust-gix-refspec-0.37.0
  (crate-source "gix-refspec" "0.37.0"
                "1bqi2sr0yzd4ay56ypy0nr4jwb30nv7y288agp9mk489z0avmba0"))

(define rust-gix-revision-0.40.0
  (crate-source "gix-revision" "0.40.0"
                "1jbh7lhlp4n4cdhgv0w81v9wahsdwm6irg9mlzyf2fclcrywy6f7"))

(define rust-gix-revision-0.41.0
  (crate-source "gix-revision" "0.41.0"
                "0ln7byd0j4gaj1d1jscj8m80sb2i3jh25bi9wijhgpknkm6gjpm7"))

(define rust-gix-revwalk-0.26.0
  (crate-source "gix-revwalk" "0.26.0"
                "05hgsv6v2n3zxwix74maldsn5a89b2f3a8y78ggfdim01arm0jhr"))

(define rust-gix-revwalk-0.27.0
  (crate-source "gix-revwalk" "0.27.0"
                "0jgbjnz69kwx9ja5w0cxamwvbk2sw0inxz4xwz1xmav4s38wmvq7"))

(define rust-gix-sec-0.13.0
  (crate-source "gix-sec" "0.13.0"
                "1kkv7sc855wfyc426zfjnljszg5x7rln38s7az5pmkwn6v33psxy"))

(define rust-gix-sec-0.13.1
  (crate-source "gix-sec" "0.13.1"
                "04fm78gn07plqfbhk9f0q2hkcqns48j20p5l325wkxfpydsxy570"))

(define rust-gix-shallow-0.8.0
  (crate-source "gix-shallow" "0.8.0"
                "0wq0kbhkslgfab67q64f0r3ghfxbx4niplspgs7d51ipxl7ndx7l"))

(define rust-gix-shallow-0.8.1
  (crate-source "gix-shallow" "0.8.1"
                "1b8mvxvhndn5dvp42hkrzihm4gclbbzrxs7dq1n231ajvasqd4qq"))

(define rust-gix-status-0.25.0
  (crate-source "gix-status" "0.25.0"
                "0czzmzg2p810a5ph9da4ynsfddms4csnfdv3vvy8q0vzrbdr9jdh"))

(define rust-gix-status-0.26.0
  (crate-source "gix-status" "0.26.0"
                "14m29i2rdg2zjsdynj44az0fj7h67ccj811j1fn8cksazxmy0hd4"))

(define rust-gix-submodule-0.25.0
  (crate-source "gix-submodule" "0.25.0"
                "1h0bg4m4f2jpxafax6zha69zabcs3fg1fnkfb7p68qiwfbz4066v"))

(define rust-gix-submodule-0.26.0
  (crate-source "gix-submodule" "0.26.0"
                "1b5z72manmx7lwgwh786xm4y9wpvyz6zi19bkrxnn12mm2pkhpdc"))

(define rust-gix-tempfile-21.0.0
  (crate-source "gix-tempfile" "21.0.0"
                "14gxs4208ih6mxhzy248r2kva7qrdkkwd3r2sm10w5s7qnkvp06j"))

(define rust-gix-tempfile-21.0.1
  (crate-source "gix-tempfile" "21.0.1"
                "05mg5ry60x3k2racbqhslbc71h9lcm8s82khv3qx9gz4kz4b56lx"))

(define rust-gix-trace-0.1.17
  (crate-source "gix-trace" "0.1.17"
                "014mp2by2z4r0vgq449gya04jl6zg1p931yql8dp4mrkb31a8hkf"))

(define rust-gix-trace-0.1.18
  (crate-source "gix-trace" "0.1.18"
                "1q32n7l0lpa70crx3vh356l6r8s7x11q3q25d35d8dw47dj176pn"))

(define rust-gix-transport-0.53.0
  (crate-source "gix-transport" "0.53.0"
                "1hvna1rllfq87v9bwj2kcnp65519qpxp2nva980ibad5zz3n846y"))

(define rust-gix-transport-0.54.0
  (crate-source "gix-transport" "0.54.0"
                "05xaw8gy39jg0ivi5nrb12c0j1jxr5sw88aiaqxs1b8w9y7sjqcm"))

(define rust-gix-traverse-0.52.0
  (crate-source "gix-traverse" "0.52.0"
                "0m8ws981dsrc2w2j48w6xdaccrnfwbglw729li1irc2n9hxvby1p"))

(define rust-gix-traverse-0.53.0
  (crate-source "gix-traverse" "0.53.0"
                "0fmkwzr5l9r81zlni2vmdf13qb3f7gnfd3gxskw47xi7hngkkpdw"))

(define rust-gix-url-0.35.0
  (crate-source "gix-url" "0.35.0"
                "0b1bq3f0gkzb9380gy1c89ginjpa8fgr6w0rwxlk0dx8101yb8hw"))

(define rust-gix-url-0.35.2
  (crate-source "gix-url" "0.35.2"
                "13bcvq8zl6yj127l00mid96zvljlyb517w44m06ik095skrqm3nj"))

(define rust-gix-utils-0.3.1
  (crate-source "gix-utils" "0.3.1"
                "1igpdrs5dxlk5y7hx8c05pkqbv8vf540lxhzb5a2i393n7gxpz5y"))

(define rust-gix-validate-0.11.0
  (crate-source "gix-validate" "0.11.0"
                "02w4yy17hvxfj6c1sxmd5dkansvlpshwnrv3fr3iz54iipwyzh8f"))

(define rust-gix-worktree-0.47.0
  (crate-source "gix-worktree" "0.47.0"
                "1c87p1cyvjanr2llfsfaghmpmjxp117ncv790fdh7h3fb1cdcapg"))

(define rust-gix-worktree-0.48.0
  (crate-source "gix-worktree" "0.48.0"
                "161gkwkprksfzxwkmcwz6qjjg82yk0jk8hslykihi8kzsdf1qf4k"))

(define rust-gix-worktree-state-0.25.0
  (crate-source "gix-worktree-state" "0.25.0"
                "1j8k97b0ar6ssgivhj98bp6pymm1vwxmsxka5l88xgaccp3sp5cq"))

(define rust-gix-worktree-stream-0.27.0
  (crate-source "gix-worktree-stream" "0.27.0"
                "1i8hj7fkb8ik3d0lmm4f122pi16ida3fp7ra0mih4l0kjhrs2f93"))

(define rust-glob-0.3.1
  (crate-source "glob" "0.3.1"
                "16zca52nglanv23q5qrwd5jinw3d3as5ylya6y1pbx47vkxvrynj"))

(define rust-glob-0.3.2
  (crate-source "glob" "0.3.2"
                "1cm2w34b5w45fxr522h5b0fv1bxchfswcj560m3pnjbia7asvld8"))

(define rust-glob-0.3.3
  (crate-source "glob" "0.3.3"
                "106jpd3syfzjfj2k70mwm0v436qbx96wig98m4q8x071yrq35hhc"))

(define rust-globset-0.4.17
  (crate-source "globset" "0.4.17"
                "0193nqd7xy7625x4ba81yarw78j8i2zi7mygfn01z52dh0q93dpa"))

(define rust-globset-0.4.18
  (crate-source "globset" "0.4.18"
                "1qsp3wg0mgxzmshcgymdlpivqlc1bihm6133pl6dx2x4af8w3psj"))

(define rust-globwalk-0.9.1
  (crate-source "globwalk" "0.9.1"
                "0mz7bsa66p2rrgnz3l94ac4kbklh7mq8j30iizyxjy4qyvmn1xqb"))

(define rust-gloo-net-0.6.0
  (crate-source "gloo-net" "0.6.0"
                "1005q761m8kbifc01pvjyjfpj0qs3szh8qaxni13vjjq39xn4vy0"))

(define rust-gloo-timers-0.2.6
  (crate-source "gloo-timers" "0.2.6"
                "0p2yqcxw0q9kclhwpgshq1r4ijns07nmmagll3lvrgl7pdk5m6cv"))

(define rust-gloo-timers-0.3.0
  (crate-source "gloo-timers" "0.3.0"
                "1519157n7xppkk6pdw5w52vy1llzn5iljkqd7q1h5609jv7l7cdv"))

(define rust-gloo-utils-0.2.0
  (crate-source "gloo-utils" "0.2.0"
                "1am31cd6889shb7158bg9zzsjcpvyzxrhfhxgia8rc8k84smam8b"))

(define rust-goblin-0.10.3
  (crate-source "goblin" "0.10.3"
                "0fk7yyglcb2g3x6cj8kv95dfb8a6msqz41mrcpz4g8y490vnx1si"))

(define rust-goblin-0.10.5
  (crate-source "goblin" "0.10.5"
                "1nawdq2lmd85a7zlaf9m8zkqqaglk8c9xlvqx90lqbdinfpnlflq"))

(define rust-google-cloud-auth-1.6.0
  (crate-source "google-cloud-auth" "1.6.0"
                "0z2fx27h3qx7i5fds5386rf4i989y907amzcxq2v4sj2856pgb9n"))

(define rust-google-cloud-gax-1.7.0
  (crate-source "google-cloud-gax" "1.7.0"
                "1bzh5f1pv46irbhhn7fx9aj557fbcrgqnv4jhgcb1v34wrgp2wr9"))

(define rust-google-cloud-rpc-1.2.0
  (crate-source "google-cloud-rpc" "1.2.0"
                "0c2h4g48yxqp90jy0abk32ygawnby779zrkbmnflz2faa5vyj45x"))

(define rust-google-cloud-wkt-1.2.1
  (crate-source "google-cloud-wkt" "1.2.1"
                "0ajwkw0hqfxx7jji028rwd9z9gq3d1r8wz0ldx5wpaag1rdydbd0"))

(define rust-grep-matcher-0.1.8
  (crate-source "grep-matcher" "0.1.8"
                "08w0i8iai5y672fp3fhqnpmlmbk663gxfh0bg0nv4nijjc8bgmrn"))

(define rust-grep-regex-0.1.14
  (crate-source "grep-regex" "0.1.14"
                "1vqjf7dk8lk9jr7i45cf5q99ily1bsj1ab41gg0br0mdqdbc5q0c"))

(define rust-grep-searcher-0.1.16
  (crate-source "grep-searcher" "0.1.16"
                "0d6wfw2vr8n2pwqzar4fi0c670axj13q2d151arfnj6w499jjqxc"))

(define rust-group-0.12.1
  (crate-source "group" "0.12.1"
                "1ixspxqdpq0hxg0hd9s6rngrp6rll21v4jjnr7ar1lzvdhxgpysx"))

(define rust-group-0.13.0
  (crate-source "group" "0.13.0"
                "0qqs2p5vqnv3zvq9mfjkmw3qlvgqb0c3cm6p33srkh7pc9sfzygh"))

(define rust-h2-0.3.27
  (crate-source "h2" "0.3.27"
                "0b92141hilij015av6i5ziw9xfx4py3lbjy17yc35z5ih01sbv0b"))

(define rust-h2-0.4.12
  (crate-source "h2" "0.4.12"
                "11hk5mpid8757z6n3v18jwb62ikffrgzjlrgpzqvkqdlzjfbdh7k"))

(define rust-h2-0.4.13
  (crate-source "h2" "0.4.13"
                "0m6w5gg0n0m1m5915bxrv8n4rlazhx5icknkslz719jhh4xdli1g"))

(define rust-half-2.4.1
  (crate-source "half" "2.4.1"
                "123q4zzw1x4309961i69igzd1wb7pj04aaii3kwasrz3599qrl3d"))

(define rust-half-2.6.0
  (crate-source "half" "2.6.0"
                "1j83v0xaqvrw50ppn0g33zig0zsbdi7xiqbzgn7sd5al57nrd4a5"))

(define rust-half-2.7.1
  (crate-source "half" "2.7.1"
                "0jyq42xfa6sghc397mx84av7fayd4xfxr4jahsqv90lmjr5xi8kf"))

(define rust-halfbrown-0.4.0
  (crate-source "halfbrown" "0.4.0"
                "02fs358fs50ii6yqhkx4mwz9rfqzlh4pk13b334192mdxprd4zhc"))

(define rust-hash32-0.3.1
  (crate-source "hash32" "0.3.1"
                "01h68z8qi5gl9lnr17nz10lay8wjiidyjdyd60kqx8ibj090pmj7"))

(define rust-hashbrown-0.12.3
  (crate-source "hashbrown" "0.12.3"
                "1268ka4750pyg2pbgsr43f0289l5zah4arir2k4igx5a8c6fg7la"))

(define rust-hashbrown-0.14.5
  (crate-source "hashbrown" "0.14.5"
                "1wa1vy1xs3mp11bn3z9dv0jricgr6a2j0zkf1g19yz3vw4il89z5"))

(define rust-hashbrown-0.15.0
  (crate-source "hashbrown" "0.15.0"
                "1yx4xq091s7i6mw6bn77k8cp4jrpcac149xr32rg8szqsj27y20y"))

(define rust-hashbrown-0.15.2
  (crate-source "hashbrown" "0.15.2"
                "12dj0yfn59p3kh3679ac0w1fagvzf4z2zp87a13gbbqbzw0185dz"))

(define rust-hashbrown-0.15.5
  (crate-source "hashbrown" "0.15.5"
                "189qaczmjxnikm9db748xyhiw04kpmhm9xj9k9hg0sgx7pjwyacj"))

(define rust-hashbrown-0.16.0
  (crate-source "hashbrown" "0.16.0"
                "13blh9j2yv77a6ni236ixiwdzbc1sh2bc4bdpaz7y859yv2bs6al"))

(define rust-hashbrown-0.16.1
  (crate-source "hashbrown" "0.16.1"
                "004i3njw38ji3bzdp9z178ba9x3k0c1pgy8x69pj7yfppv4iq7c4"))

(define rust-hashlink-0.10.0
  (crate-source "hashlink" "0.10.0"
                "1h8lzvnl9qxi3zyagivzz2p1hp6shgddfmccyf6jv7s1cdicz0kk"))

(define rust-hashlink-0.9.1
  (crate-source "hashlink" "0.9.1"
                "1byq4nyrflm5s6wdx5qwp96l1qbp2d0nljvrr5yqrsfy51qzz93b"))

(define rust-hax-lib-0.3.5
  (crate-source "hax-lib" "0.3.5"
                "11mfaa9s2qdmdaf1n65z3r4my564nlw24awv47h6i73ks5kbmnbl"))

(define rust-hax-lib-macros-0.3.5
  (crate-source "hax-lib-macros" "0.3.5"
                "1wcbd2djp2jvyih3vwnydabcgz3adgx170ynw6yd2n0s4dx7gfi4"))

(define rust-hax-lib-macros-types-0.3.5
  (crate-source "hax-lib-macros-types" "0.3.5"
                "05fm1bl98wcbz1l87sc2wrz743ij0lp7rlkw845i89blglbijzl6"))

(define rust-hdrhistogram-7.5.4
  (crate-source "hdrhistogram" "7.5.4"
                "07ai0r66l1n53f2757gv07za1l5g1bprb7zz4v75kpbky6c92p3n"
                #:snippet '(delete-file-recursively "tests")))

(define rust-heapless-0.8.0
  (crate-source "heapless" "0.8.0"
                "1b9zpdjv4qkl2511s2c80fz16fx9in4m9qkhbaa8j73032v9xyqb"))

(define rust-heck-0.5.0
  (crate-source "heck" "0.5.0"
                "1sjmpsdl8czyh9ywl3qcsfsq9a307dg4ni2vnlwgnzzqhc4y0113"))

(define rust-hermit-abi-0.3.9
  (crate-source "hermit-abi" "0.3.9"
                "092hxjbjnq5fmz66grd9plxd0sh6ssg5fhgwwwqbrzgzkjwdycfj"))

(define rust-hermit-abi-0.4.0
  (crate-source "hermit-abi" "0.4.0"
                "1k1zwllx6nfq417hy38x4akw1ivlv68ymvnzyxs76ffgsqcskxpv"))

(define rust-hermit-abi-0.5.2
  (crate-source "hermit-abi" "0.5.2"
                "1744vaqkczpwncfy960j2hxrbjl1q01csm84jpd9dajbdr2yy3zw"))

(define rust-hex-0.4.3
  (crate-source "hex" "0.4.3"
                "0w1a4davm1lgzpamwnba907aysmlrnygbqmfis2mqjx5m552a93z"))

(define rust-hex-literal-0.4.1
  (crate-source "hex-literal" "0.4.1"
                "0iny5inkixsdr41pm2vkqh3fl66752z5j5c0cdxw16yl9ryjdqkg"))

(define rust-hkdf-0.12.4
  (crate-source "hkdf" "0.12.4"
                "1xxxzcarz151p1b858yn5skmhyrvn8fs4ivx5km3i1kjmnr8wpvv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-hmac-0.12.1
  (crate-source "hmac" "0.12.1"
                "0pmbr069sfg76z7wsssfk5ddcqd9ncp79fyz6zcm6yn115yc6jbc"
                #:snippet '(delete-file-recursively "tests")))

(define rust-home-0.5.11
  (crate-source "home" "0.5.11"
                "1kxb4k87a9sayr8jipr7nq9wpgmjk4hk4047hmf9kc24692k75aq"))

(define rust-home-0.5.12
  (crate-source "home" "0.5.12"
                "13bjyzgx6q9srnfvl43dvmhn93qc8mh5w7cylk2g13sj3i3pyqnc"))

(define rust-homedir-0.3.6
  (crate-source "homedir" "0.3.6"
                "09s57jid73dl8zw8wpxv1nzbn0fhw62lmrcbi79dicjp51fk3pv8"))

(define rust-hostname-0.3.1
  (crate-source "hostname" "0.3.1"
                "0rz8yf70cvzl3nry71m4bz9w6x4j9kdz3qng6pnwhk2h20z1qwrw"))

(define rust-html-escape-0.2.13
  (crate-source "html-escape" "0.2.13"
                "0xml3hswv0205fbm5iq7dqiwjkr6d245xkfppwi7wqjdfr4x86kd"))

(define rust-http-0.2.12
  (crate-source "http" "0.2.12"
                "1w81s4bcbmcj9bjp7mllm8jlz6b31wzvirz8bgpzbqkpwmbvn730"))

(define rust-http-1.3.1
  (crate-source "http" "1.3.1"
                "0r95i5h7dr1xadp1ac9453w0s62s27hzkam356nyx2d9mqqmva7l"))

(define rust-http-1.4.0
  (crate-source "http" "1.4.0"
                "06iind4cwsj1d6q8c2xgq8i2wka4ps74kmws24gsi1bzdlw2mfp3"))

(define rust-http-auth-0.1.10
  (crate-source "http-auth" "0.1.10"
                "08l8z75cpda5y25cnd5fzgsahb35xn29qlgl9j12dy9f8sls83qm"))

(define rust-http-body-0.4.6
  (crate-source "http-body" "0.4.6"
                "1lmyjfk6bqk6k9gkn1dxq770sb78pqbqshga241hr5p995bb5skw"))

(define rust-http-body-1.0.1
  (crate-source "http-body" "1.0.1"
                "111ir5k2b9ihz5nr9cz7cwm7fnydca7dx4hc7vr16scfzghxrzhy"))

(define rust-http-body-util-0.1.3
  (crate-source "http-body-util" "0.1.3"
                "0jm6jv4gxsnlsi1kzdyffjrj8cfr3zninnxpw73mvkxy4qzdj8dh"))

(define rust-http-cache-0.21.0
  (crate-source "http-cache" "0.21.0"
                "0fkjvffkkp4c72b0623nwswiijqf5z6swnbmkn96h8csjhd5cdql"))

(define rust-http-cache-reqwest-0.16.0
  (crate-source "http-cache-reqwest" "0.16.0"
                "11hq210kaw4lczlvxj35f31czgcf0wg9449nldfsdck6l1ssgk4c"))

(define rust-http-cache-semantics-2.1.1
  (crate-source "http-cache-semantics" "2.1.1"
                "0abi9v57fkyg42x1s4pbj6lf8snxknq81ibx6cifcvybjh7j84a3"))

(define rust-http-content-range-0.2.3
  (crate-source "http-content-range" "0.2.3"
                "10hcmchbxjd9s0sqfvydvdjbflnmjj9fdklfwzxfi6ksysm7pxk3"))

(define rust-http-content-range-0.2.4
  (crate-source "http-content-range" "0.2.4"
                "1ldsicwiayjwbb806kyzz73d0fhckxzlm9qjb7kcw8y7rqkvgkb6"))

(define rust-http-req-0.12.0
  (crate-source "http_req" "0.12.0"
                "17jlw6m7jy0agp81k3lyd8s0k4wp5jbcdqpdm2nfs57lhq4qn84j"))

(define rust-http-serde-2.1.1
  (crate-source "http-serde" "2.1.1"
                "1z97a3q05h7ndpbvi24ywkc4jikf86bfg4fhr2976xg3b62nq18g"))

(define rust-httparse-1.10.1
  (crate-source "httparse" "1.10.1"
                "11ycd554bw2dkgw0q61xsa7a4jn1wb1xbfacmf3dbwsikvkkvgvd"))

(define rust-httpdate-1.0.3
  (crate-source "httpdate" "1.0.3"
                "1aa9rd2sac0zhjqh24c9xvir96g188zldkx0hr6dnnlx5904cfyz"))

(define rust-human-bytes-0.4.3
  (crate-source "human_bytes" "0.4.3"
                "13ilqakgjjfk5rjn7c329xwi9z0i10k8ichcckvsn92hafj5bwli"))

(define rust-human-format-1.2.1
  (crate-source "human_format" "1.2.1"
                "0jv24az0hb269iar8gk9sbdpfmbyn5csjfnblfwgdg752qzrbv7a"))

(define rust-human-panic-2.0.4
  (crate-source "human-panic" "2.0.4"
                "1n10a74vydbr1ifjxgkfxyngq1zasmycmr51sk5a7m3wjnh0g2ls"))

(define rust-humansize-2.1.3
  (crate-source "humansize" "2.1.3"
                "1msxd1akb3dydsa8qs461sds9krwnn31szvqgaq93p4x0ad1rdbc"))

(define rust-humantime-2.1.0
  (crate-source "humantime" "2.1.0"
                "1r55pfkkf5v0ji1x6izrjwdq9v6sc7bv99xj6srywcar37xmnfls"))

(define rust-humantime-2.3.0
  (crate-source "humantime" "2.3.0"
                "092lpipp32ayz4kyyn4k3vz59j9blng36wprm5by0g2ykqr14nqk"))

(define rust-hybrid-array-0.4.7
  (crate-source "hybrid-array" "0.4.7"
                "0ifwcs8p13agzb4gmx09w970lqf8jq1xmr16riiba0sq7zbjkcp1"))

(define rust-hyper-0.14.32
  (crate-source "hyper" "0.14.32"
                "1rvcb0smz8q1i0y6p7rwxr02x5sclfg2hhxf3g0774zczn0cgps1"))

(define rust-hyper-1.7.0
  (crate-source "hyper" "1.7.0"
                "07n59pxzlq621z611cbpvh7p4h9h15v0r7m5wgxygpx02d5aafpb"))

(define rust-hyper-1.8.1
  (crate-source "hyper" "1.8.1"
                "04cxr8j5y86bhxxlyqb8xkxjskpajk7cxwfzzk4v3my3a3rd9cia"))

(define rust-hyper-rustls-0.24.2
  (crate-source "hyper-rustls" "0.24.2"
                "1475j4a2nczz4aajzzsq3hpwg1zacmzbqg393a14j80ff8izsgpc"))

(define rust-hyper-rustls-0.27.7
  (crate-source "hyper-rustls" "0.27.7"
                "0n6g8998szbzhnvcs1b7ibn745grxiqmlpg53xz206v826v3xjg3"))

(define rust-hyper-timeout-0.5.2
  (crate-source "hyper-timeout" "0.5.2"
                "1c431l5ckr698248yd6bnsmizjy2m1da02cbpmsnmkpvpxkdb41b"))

(define rust-hyper-tls-0.6.0
  (crate-source "hyper-tls" "0.6.0"
                "1q36x2yps6hhvxq5r7mc8ph9zz6xlb573gx0x3yskb0fi736y83h"))

(define rust-hyper-util-0.1.16
  (crate-source "hyper-util" "0.1.16"
                "0pmw8gqkqjnsdrxdy5wd5q8z1gh7caxqk2an7b4s53byghkhb6wd"))

(define rust-hyper-util-0.1.20
  (crate-source "hyper-util" "0.1.20"
                "186zdc58hmm663csmjvrzgkr6jdh93sfmi3q2pxi57gcaqjpqm4n"))

(define rust-i18n-config-0.4.8
  (crate-source "i18n-config" "0.4.8"
                "1vv31hz9zpzqz1ddpisxm2iz6c2swchlnd4l7hh2w98di86bj1iy"))

(define rust-i18n-embed-0.15.4
  (crate-source "i18n-embed" "0.15.4"
                "1i04hjbwg1y0sgvqbfvq54sf70k7rngrkgnx0vgnszprjcngr7v6"))

(define rust-i18n-embed-fl-0.9.4
  (crate-source "i18n-embed-fl" "0.9.4"
                "0b9wqnp8zy531xqjsr3a7ss3483j3561hdf5fqvi9iiz1ffrdch4"))

(define rust-i18n-embed-impl-0.8.4
  (crate-source "i18n-embed-impl" "0.8.4"
                "1hmnimlv310cirg8nx77nf8q1si4hq1yarkg5kyfc7rxabhc0b0g"))

(define rust-iana-time-zone-0.1.61
  (crate-source "iana-time-zone" "0.1.61"
                "085jjsls330yj1fnwykfzmb2f10zp6l7w4fhq81ng81574ghhpi3"))

(define rust-iana-time-zone-0.1.64
  (crate-source "iana-time-zone" "0.1.64"
                "1yz980fmhaq9bdkasz35z63az37ci6kzzfhya83kgdqba61pzr9k"))

(define rust-iana-time-zone-0.1.65
  (crate-source "iana-time-zone" "0.1.65"
                "0w64khw5p8s4nzwcf36bwnsmqzf61vpwk9ca1920x82bk6nwj6z3"))

(define rust-iana-time-zone-haiku-0.1.2
  (crate-source "iana-time-zone-haiku" "0.1.2"
                "17r6jmj31chn7xs9698r122mapq85mfnv98bb4pg6spm0si2f67k"))

(define rust-icu-casemap-2.1.1
  (crate-source "icu_casemap" "2.1.1"
                "18gv87w8d3sk038g0fkzqhvb7sd9xaj4y0c95wy24ldzx21rkjnl"))

(define rust-icu-casemap-data-2.1.1
  (crate-source "icu_casemap_data" "2.1.1"
                "0l0lmm4wqv2sbqb811b30yqs8bwx9vwsrq0r781h3cwr1wyndm4q"))

(define rust-icu-collections-2.0.0
  (crate-source "icu_collections" "2.0.0"
                "0izfgypv1hsxlz1h8fc2aak641iyvkak16aaz5b4aqg3s3sp4010"))

(define rust-icu-collections-2.1.1
  (crate-source "icu_collections" "2.1.1"
                "0hsblchsdl64q21qwrs4hvc2672jrf466zivbj1bwyv606bn8ssc"))

(define rust-icu-locale-core-2.0.0
  (crate-source "icu_locale_core" "2.0.0"
                "02phv7vwhyx6vmaqgwkh2p4kc2kciykv2px6g4h8glxfrh02gphc"))

(define rust-icu-locale-core-2.1.1
  (crate-source "icu_locale_core" "2.1.1"
                "1djvdc2f5ylmp1ymzv4gcnmq1s4hqfim9nxlcm173lsd01hpifpd"))

(define rust-icu-normalizer-2.0.0
  (crate-source "icu_normalizer" "2.0.0"
                "0ybrnfnxx4sf09gsrxri8p48qifn54il6n3dq2xxgx4dw7l80s23"))

(define rust-icu-normalizer-2.1.1
  (crate-source "icu_normalizer" "2.1.1"
                "16dmn5596la2qm0r3vih0bzjfi0vx9a20yqjha6r1y3vnql8hv2z"))

(define rust-icu-normalizer-data-2.0.0
  (crate-source "icu_normalizer_data" "2.0.0"
                "1lvjpzxndyhhjyzd1f6vi961gvzhj244nribfpdqxjdgjdl0s880"))

(define rust-icu-normalizer-data-2.1.1
  (crate-source "icu_normalizer_data" "2.1.1"
                "02jnzizg6q75m41l6c13xc7nkc5q8yr1b728dcgfhpzw076wrvbs"))

(define rust-icu-properties-2.0.1
  (crate-source "icu_properties" "2.0.1"
                "0az349pjg8f18lrjbdmxcpg676a7iz2ibc09d2wfz57b3sf62v01"))

(define rust-icu-properties-2.1.2
  (crate-source "icu_properties" "2.1.2"
                "1v3lbmhhi7i6jgw51ikjb1p50qh5rb67grlkdnkc63l7zq1gq2q2"))

(define rust-icu-properties-data-2.0.1
  (crate-source "icu_properties_data" "2.0.1"
                "0cnn3fkq6k88w7p86w7hsd1254s4sl783rpz4p6hlccq74a5k119"))

(define rust-icu-properties-data-2.1.2
  (crate-source "icu_properties_data" "2.1.2"
                "1bvpkh939rgzrjfdb7hz47v4wijngk0snmcgrnpwc9fpz162jv31"))

(define rust-icu-provider-2.0.0
  (crate-source "icu_provider" "2.0.0"
                "1bz5v02gxv1i06yhdhs2kbwxkw3ny9r2vvj9j288fhazgfi0vj03"))

(define rust-icu-provider-2.1.1
  (crate-source "icu_provider" "2.1.1"
                "0576b7dizgyhpfa74kacv86y4g1p7v5ffd6c56kf1q82rvq2r5l5"))

(define rust-id-arena-2.3.0
  (crate-source "id-arena" "2.3.0"
                "0m6rs0jcaj4mg33gkv98d71w3hridghp5c4yr928hplpkgbnfc1x"))

(define rust-ident-case-1.0.1
  (crate-source "ident_case" "1.0.1"
                "0fac21q6pwns8gh1hz3nbq15j8fi441ncl6w4vlnd1cmc55kiq5r"))

(define rust-idna-0.4.0
  (crate-source "idna" "0.4.0"
                "0z4i1dhqk83bbv230pp1c31dqdlnscvqxvc85n40ihgvgfqdc83x"))

(define rust-idna-0.5.0
  (crate-source "idna" "0.5.0"
                "1xhjrcjqq0l5bpzvdgylvpkgk94panxgsirzhjnnqfdgc4a9nkb3"))

(define rust-idna-1.1.0
  (crate-source "idna" "1.1.0"
                "1pp4n7hppm480zcx411dsv9wfibai00wbpgnjj4qj0xa7kr7a21v"))

(define rust-idna-adapter-1.2.1
  (crate-source "idna_adapter" "1.2.1"
                "0i0339pxig6mv786nkqcxnwqa87v4m94b2653f6k3aj0jmhfkjis"))

(define rust-ignore-0.4.24
  (crate-source "ignore" "0.4.24"
                "00q41xq3wri74kpjmxb60mpkpj81n4pfa0wdqby2lhv4jipnwxw1"))

(define rust-ignore-0.4.25
  (crate-source "ignore" "0.4.25"
                "0jlv2s4fxqj9fsz6y015j5vbz6i475hj80j9q3sy05d0cniq5myk"))

(define rust-im-15.1.0
  (crate-source "im" "15.1.0"
                "1sg0jy9y0l3lqjpjyclj6kspi027mx177dgrmacgjni8y0zx7b6h"))

(define rust-im-lists-0.12.1
  (crate-source "im-lists" "0.12.1"
                "0c4059pqiip3wiicw8vpd37hbk9lqspdg5bgpbavhip7ma6yp444"))

(define rust-im-rc-15.1.0
  (crate-source "im-rc" "15.1.0"
                "1zp5vdjj4b4lg8jnrz0wmdln2cdd9gn24a4psdvwd050bykma6dg"))

(define rust-image-0.25.6
  (crate-source "image" "0.25.6"
                "06i522bq4qlwylwnlmcn0sgqg72swwan544aldbhi0drwr66cdfv"))

(define rust-image-0.25.9
  (crate-source "image" "0.25.9"
                "06lwa4ag3zcmjzivl356q0qhgxxqpkp7qwda7x0mjrkq21n6ql76"))

(define rust-image-webp-0.2.4
  (crate-source "image-webp" "0.2.4"
                "1hz814csyi9283vinzlkix6qpnd6hs3fkw7xl6z2zgm4w7rrypjj"))

(define rust-imagesize-0.11.0
  (crate-source "imagesize" "0.11.0"
                "1bww55igw5gwf6hvzawdw9hl3sjsasqs2m1jx2qjh5scandx8amp"))

(define rust-imagesize-0.14.0
  (crate-source "imagesize" "0.14.0"
                "1725g398w4v35qrv9s3gl8gl5cqj5cwkamn7mvvl12y4niblxr89"))

(define rust-imara-diff-0.1.8
  (crate-source "imara-diff" "0.1.8"
                "1lmk5dpha2fhahrnsrgavxn1qz6ydp1w8jz8fpvlb28p89ylplqp"))

(define rust-imara-diff-0.2.0
  (crate-source "imara-diff" "0.2.0"
                "0p2wmak4pbqfa93fihply18kq8q0nxg6zl0dhampipv6yxid809g"))

(define rust-imbl-sized-chunks-0.1.3
  (crate-source "imbl-sized-chunks" "0.1.3"
                "0bf2abqdcpzw7ma2hirh6w0nxf8ga41bvzmjay6jz9hqaq042hlg"))

(define rust-imgref-1.12.0
  (crate-source "imgref" "1.12.0"
                "1j3iwdal9mdkmyrsms3lz4n1bxxxjxss2jvbmh662fns63fcxig7"))

(define rust-impl-tools-0.11.4
  (crate-source "impl-tools" "0.11.4"
                "021jxj9bh5k29s2iwmblwsn4m86l8rski252zpi22n7vkali9qqa"))

(define rust-impl-tools-lib-0.11.4
  (crate-source "impl-tools-lib" "0.11.4"
                "1pwx0hfrdjri3h9bzn9c5vyv0fxwp6f6xyhvav9zgh9ivwv90sdb"))

(define rust-indenter-0.3.4
  (crate-source "indenter" "0.3.4"
                "1maq7yl2px9y40f68c2g2gjsq93rabphzp5shinj8nsldplfckcn"))

(define rust-indexmap-1.9.3
  (crate-source "indexmap" "1.9.3"
                "16dxmy7yvk51wvnih3a3im6fp5lmx0wx76i03n06wyak6cwhw1xx"))

(define rust-indexmap-2.10.0
  (crate-source "indexmap" "2.10.0"
                "0qd6g26gxzl6dbf132w48fa8rr95glly3jhbk90i29726d9xhk7y"))

(define rust-indexmap-2.12.1
  (crate-source "indexmap" "2.12.1"
                "1wmcfk7g7d9wz1dninlijx70kfkzz6d5r36nyi2hdjjvaqmvpm0a"))

(define rust-indexmap-2.13.0
  (crate-source "indexmap" "2.13.0"
                "05qh5c4h2hrnyypphxpwflk45syqbzvqsvvyxg43mp576w2ff53p"))

(define rust-indexmap-2.6.0
  (crate-source "indexmap" "2.6.0"
                "1nmrwn8lbs19gkvhxaawffzbvrpyrb5y3drcrr645x957kz0fybh"))

(define rust-indexmap-2.7.1
  (crate-source "indexmap" "2.7.1"
                "0lmnm1zbr5gq3wic3d8a76gpvampridzwckfl97ckd5m08mrk74c"))

(define rust-indicatif-0.17.11
  (crate-source "indicatif" "0.17.11"
                "0db2b2r79r9x8x4lysq1ci9xm13c0xg0sqn3z960yh2bk2430fqq"))

(define rust-indicatif-0.18.0
  (crate-source "indicatif" "0.18.0"
                "1kg1wi3x9x15f22q99spfzcg5fzlmhcc5i6aqjxyssyh8vcld9kh"))

(define rust-indicatif-0.18.4
  (crate-source "indicatif" "0.18.4"
                "1sz9p1a7i0z666psqzjdpi8xa11icmnpfd4q4dyxm4ihh0ihyir5"))

(define rust-indoc-2.0.6
  (crate-source "indoc" "2.0.6"
                "1gbn2pkx5sgbd9lp05d2bkqpbfgazi0z3nvharh5ajah11d29izl"))

(define rust-indoc-2.0.7
  (crate-source "indoc" "2.0.7"
                "01np60qdq6lvgh8ww2caajn9j4dibx9n58rvzf7cya1jz69mrkvr"))

(define rust-inotify-0.11.0
  (crate-source "inotify" "0.11.0"
                "1wq8m657rl085cg59p38sc5y62xy9yhhpvxbkd7n1awi4zzwqzgk"))

(define rust-inotify-0.11.1
  (crate-source "inotify" "0.11.1"
                "16fiffnqhfdwzgrv3wcnaih0a9xbx1a44nma1yn5idr83apkwnxx"))

(define rust-inotify-sys-0.1.5
  (crate-source "inotify-sys" "0.1.5"
                "1syhjgvkram88my04kv03s0zwa66mdwa5v7ddja3pzwvx2sh4p70"))

(define rust-inout-0.1.3
  (crate-source "inout" "0.1.3"
                "1xf9gf09nc7y1a261xlfqsf66yn6mb81ahlzzyyd1934sr9hbhd0"))

(define rust-inout-0.1.4
  (crate-source "inout" "0.1.4"
                "008xfl1jn9rxsq19phnhbimccf4p64880jmnpg59wqi07kk117w7"))

(define rust-insta-1.40.0
  (crate-source "insta" "1.40.0"
                "0q5b0ssw8ilj0ni6s2swpd1spv78q5yxp594fxl1i13kg8fa94v5"))

(define rust-insta-1.43.2
  (crate-source "insta" "1.43.2"
                "181m173v4f7s2f3j0lq462s0r6yg60y7fgxmnm1hy06yxd3vdza6"))

(define rust-insta-1.46.3
  (crate-source "insta" "1.46.3"
                "1r0mc4sjayarbl5cbizk4wa0hwwakcwj836f6k5ww73zgk4bhbg8"))

(define rust-instability-0.3.10
  (crate-source "instability" "0.3.10"
                "170dsap2il7fpx85dylb4q979czrbj77ay6v77vpvvpgdqcv0y37"))

(define rust-instability-0.3.11
  (crate-source "instability" "0.3.11"
                "07f1apjp00nzkwmzfzlfm6p4klddf0g2scgdhqnds66dqq2p4yrm"))

(define rust-instability-0.3.2
  (crate-source "instability" "0.3.2"
                "0v44jwiy65w0530qq1bbyl3hr3yzxnkbzsznmp2al6shzs6hqfmj"))

(define rust-instability-0.3.9
  (crate-source "instability" "0.3.9"
                "16pbfp50y1f6qqifk77zymz7r20f96v2gjc84vb8frwk1f080pa3"))

(define rust-instant-0.1.13
  (crate-source "instant" "0.1.13"
                "08h27kzvb5jw74mh0ajv0nv9ggwvgqm8ynjsn2sa9jsks4cjh970"))

(define rust-internal-russh-forked-ssh-key-0.6.16+upstream-0.6.7
  (crate-source "internal-russh-forked-ssh-key" "0.6.16+upstream-0.6.7"
                "19kd3dqqqym0jq1ghrd309nk9nmfa77nnbbf4hp31jwzv6xz4i7y"))

(define rust-interpolate-name-0.2.4
  (crate-source "interpolate_name" "0.2.4"
                "0q7s5mrfkx4p56dl8q9zq71y1ysdj4shh6f28qf9gly35l21jj63"))

(define rust-intl-memoizer-0.5.3
  (crate-source "intl-memoizer" "0.5.3"
                "0gqn5wwhzacvj0z25r5r3l2pajg9c8i1ivh7g8g8dszm8pis439i"))

(define rust-intl-pluralrules-7.0.2
  (crate-source "intl_pluralrules" "7.0.2"
                "0wprd3h6h8nfj62d8xk71h178q7zfn3srxm787w4sawsqavsg3h7"))

(define rust-io-close-0.3.7
  (crate-source "io-close" "0.3.7"
                "1g4hldfn436rkrx3jlm4az1y5gdmkcixdlhkwy64yx06gx2czbcw"))

(define rust-io-tee-0.1.1
  (crate-source "io_tee" "0.1.1"
                "013ka85akdcsj9rr92jrkm4jia9s8ihirpqi0ncqc6156kppqgsb"))

(define rust-io-uring-0.7.9
  (crate-source "io-uring" "0.7.9"
                "1i60fxfbxypfgfmq883kwxgldxcjlnnwjazgjiys3893fvrqfdfr"))

(define rust-ipconfig-0.3.2
  (crate-source "ipconfig" "0.3.2"
                "0zwr0x3jnqmjdqqbzhb0nid011qyhcyfdfqv32cdw85pjqpvk3dm"))

(define rust-ipnet-2.10.1
  (crate-source "ipnet" "2.10.1"
                "025p9wm94q1w2l13hbbr4cbmfygly3a2ag8g5s618l2jhq4l3hnx"))

(define rust-ipnet-2.11.0
  (crate-source "ipnet" "2.11.0"
                "0c5i9sfi2asai28m8xp48k5gvwkqrg5ffpi767py6mzsrswv17s6"))

(define rust-ipnet-2.12.0
  (crate-source "ipnet" "2.12.0"
                "1qpq2y0asyv0jppw7zww9y96fpnpinwap8a0phhqqgyy3znnz3yr"))

(define rust-ipnetwork-0.20.0
  (crate-source "ipnetwork" "0.20.0"
                "03hhmxyimz0800z44wl3z1ak8iw91xcnk7sgx5p5jinmx50naimz"))

(define rust-iri-string-0.7.10
  (crate-source "iri-string" "0.7.10"
                "06kk3a5jz576p7vrpf7zz9jv3lrgcyp7pczcblcxdnryg3q3h4y9"))

(define rust-iri-string-0.7.11
  (crate-source "iri-string" "0.7.11"
                "1sz5y5a9zqhh1n5fb25k2vipl8b5yskpj4hn2s1wh0fcb67l3ryq"))

(define rust-iri-string-0.7.8
  (crate-source "iri-string" "0.7.8"
                "1cl0wfq97wq4s1p4dl0ix5cfgsc5fn7l22ljgw9ab9x1qglypifv"))

(define rust-is-ci-1.2.0
  (crate-source "is_ci" "1.2.0"
                "0ifwvxmrsj4r29agfzr71bjq6y1bihkx38fbzafq5vl0jn1wjmbn"))

(define rust-is-docker-0.2.0
  (crate-source "is-docker" "0.2.0"
                "1cyibrv6817cqcpf391m327ss40xlbik8wxcv5h9pj9byhksx2wj"))

(define rust-is-executable-1.0.5
  (crate-source "is_executable" "1.0.5"
                "1i78ss45h94nwabbn6ki64a91djlli8zdwwbh56jj9kvhssbiaxs"))

(define rust-is-terminal-0.4.15
  (crate-source "is-terminal" "0.4.15"
                "0dzdvjg3f10cfv8wi1dcnw6rq7mcwss1nzdwmrb9zkim7zaj76z1"))

(define rust-is-terminal-0.4.16
  (crate-source "is-terminal" "0.4.16"
                "1acm63whnpwiw1padm9bpqz04sz8msymrmyxc55mvlq8hqqpykg0"))

(define rust-is-terminal-0.4.17
  (crate-source "is-terminal" "0.4.17"
                "0ilfr9n31m0k6fsm3gvfrqaa62kbzkjqpwcd9mc46klfig1w2h1n"))

(define rust-is-terminal-polyfill-1.70.1
  (crate-source "is_terminal_polyfill" "1.70.1"
                "1kwfgglh91z33kl0w5i338mfpa3zs0hidq5j4ny4rmjwrikchhvr"))

(define rust-is-terminal-polyfill-1.70.2
  (crate-source "is_terminal_polyfill" "1.70.2"
                "15anlc47sbz0jfs9q8fhwf0h3vs2w4imc030shdnq54sny5i7jx6"))

(define rust-is-wsl-0.4.0
  (crate-source "is-wsl" "0.4.0"
                "19bs5pq221d4bknnwiqqkqrnsx2in0fsk8fylxm1747iim4hjdhp"))

(define rust-isahc-1.7.2
  (crate-source "isahc" "1.7.2"
                "1scfgyv3dpjbkqa9im25cd12cs6rbd8ygcaw67f3dx41sys08kik"))

(define rust-itertools-0.10.5
  (crate-source "itertools" "0.10.5"
                "0ww45h7nxx5kj6z2y6chlskxd1igvs4j507anr6dzg99x1h25zdh"))

(define rust-itertools-0.12.1
  (crate-source "itertools" "0.12.1"
                "0s95jbb3ndj1lvfxyq5wanc0fm0r6hg6q4ngb92qlfdxvci10ads"))

(define rust-itertools-0.13.0
  (crate-source "itertools" "0.13.0"
                "11hiy3qzl643zcigknclh446qb9zlg4dpdzfkjaa9q9fqpgyfgj1"))

(define rust-itertools-0.14.0
  (crate-source "itertools" "0.14.0"
                "118j6l1vs2mx65dqhwyssbrxpawa90886m3mzafdvyip41w2q69b"))

(define rust-itoa-0.4.8
  (crate-source "itoa" "0.4.8"
                "1m1dairwyx8kfxi7ab3b5jc71z1vigh9w4shnhiajji9avzr26dp"))

(define rust-itoa-1.0.11
  (crate-source "itoa" "1.0.11"
                "0nv9cqjwzr3q58qz84dcz63ggc54yhf1yqar1m858m1kfd4g3wa9"))

(define rust-itoa-1.0.14
  (crate-source "itoa" "1.0.14"
                "0x26kr9m062mafaxgcf2p6h2x7cmixm0zw95aipzn2hr3d5jlnnp"))

(define rust-itoa-1.0.15
  (crate-source "itoa" "1.0.15"
                "0b4fj9kz54dr3wam0vprjwgygvycyw8r0qwg7vp19ly8b2w16psa"))

(define rust-itoa-1.0.17
  (crate-source "itoa" "1.0.17"
                "1lh93xydrdn1g9x547bd05g0d3hra7pd1k4jfd2z1pl1h5hwdv4j"))

(define rust-itoa-1.0.18
  (crate-source "itoa" "1.0.18"
                "10jnd1vpfkb8kj38rlkn2a6k02afvj3qmw054dfpzagrpl6achlg"))

(define rust-jiff-0.2.15
  (crate-source "jiff" "0.2.15"
                "0jby6kbs2ra33ji0rx4swcp66jzmcvgszc5v4izwfsgbn6w967xy"))

(define rust-jiff-0.2.18
  (crate-source "jiff" "0.2.18"
                "0l6g3vkqa7imd3nsvizmb648jn0gcadiydh3zq4rjvcxqjj8szp6"))

(define rust-jiff-0.2.20
  (crate-source "jiff" "0.2.20"
                "0hv59kcqj5sc0jgk4q7yrq5dp8yb3qlan98qk3s36sq9ribc6ry8"))

(define rust-jiff-0.2.22
  (crate-source "jiff" "0.2.22"
                "1hni7qv2j2kbjisw84r7y6gxdb8qx534vw92nmz13nc7gjy496w1"))

(define rust-jiff-static-0.2.15
  (crate-source "jiff-static" "0.2.15"
                "1d4l4pvlhz3w487gyhnzvagpbparspv4c8f35qk6g5w9zx8k8d03"))

(define rust-jiff-static-0.2.18
  (crate-source "jiff-static" "0.2.18"
                "0y3fks93ij3frb1jnpzi68b9kssm3rvwpmkgdjlakv4py7klxj70"))

(define rust-jiff-static-0.2.20
  (crate-source "jiff-static" "0.2.20"
                "1rcvbp9aj8ll4ljxcgzq4l2h9idmkb0v6mdvf3r3i5r64m1np57p"))

(define rust-jiff-static-0.2.22
  (crate-source "jiff-static" "0.2.22"
                "18fljj75vxqvq1v55s074pbbrjy67qg1p2f0cvbmzhzc33dm40j7"))

(define rust-jiff-tzdb-0.1.4
  (crate-source "jiff-tzdb" "0.1.4"
                "09350bna4vxdn2fv7gd08ay41llkflmfyvpx5d6l088axc2kfa61"
                #:snippet '(delete-file "concatenated-zoneinfo.dat")))

(define rust-jiff-tzdb-0.1.5
  (crate-source "jiff-tzdb" "0.1.5"
                "1hm5xn3q092zac6apjy4492ddid473mwa0d64z5f5f95yyzix5v8"
                #:snippet '(delete-file "concatenated-zoneinfo.dat")))

(define rust-jiff-tzdb-platform-0.1.3
  (crate-source "jiff-tzdb-platform" "0.1.3"
                "1s1ja692wyhbv7f60mc0x90h7kn1pv65xkqi2y4imarbmilmlnl7"))

(define rust-jni-0.21.1
  (crate-source "jni" "0.21.1"
                "15wczfkr2r45slsljby12ymf2hij8wi5b104ghck9byjnwmsm1qs"))

(define rust-jni-sys-0.3.0
  (crate-source "jni-sys" "0.3.0"
                "0c01zb9ygvwg9wdx2fii2d39myzprnpqqhy7yizxvjqp5p04pbwf"))

(define rust-jobserver-0.1.32
  (crate-source "jobserver" "0.1.32"
                "1l2k50qmj84x9mn39ivjz76alqmx72jhm12rw33zx9xnpv5xpla8"))

(define rust-jobserver-0.1.33
  (crate-source "jobserver" "0.1.33"
                "12jkn3cxvfs7jsb6knmh9y2b41lwmrk3vdqywkmssx61jzq65wiq"))

(define rust-jobserver-0.1.34
  (crate-source "jobserver" "0.1.34"
                "0cwx0fllqzdycqn4d6nb277qx5qwnmjdxdl0lxkkwssx77j3vyws"))

(define rust-jpeg-decoder-0.3.2
  (crate-source "jpeg-decoder" "0.3.2"
                "01qs04rnackrc5xhw7w9difn2h3pqsdbhgdz7nqn9gklicfhz080"
                #:snippet '(delete-file-recursively "benches")))

(define rust-js-sys-0.3.70
  (crate-source "js-sys" "0.3.70"
                "0yp3rz7vrn9mmqdpkds426r1p9vs6i8mkxx8ryqdfadr0s2q0s0q"))

(define rust-js-sys-0.3.77
  (crate-source "js-sys" "0.3.77"
                "13x2qcky5l22z4xgivi59xhjjx4kxir1zg7gcj0f1ijzd4yg7yhw"))

(define rust-js-sys-0.3.83
  (crate-source "js-sys" "0.3.83"
                "1n71vpxrzclly0530lwkcsx6mg73lipam2ak3rr1ypzmqw4kfjj6"))

(define rust-js-sys-0.3.85
  (crate-source "js-sys" "0.3.85"
                "1csmb42fxjmzjdgc790bgw77sf1cb9ydm5rdsnh5qj4miszjx54c"))

(define rust-js-sys-0.3.91
  (crate-source "js-sys" "0.3.91"
                "171rzgq33wc1nxkgnvhlqqwwnrifs13mg3jjpjj5nf1z0yvib5xl"))

(define rust-js-sys-0.3.92
  (crate-source "js-sys" "0.3.92"
                "15gr27bg97yzcxx13kab95xcjajlxbypfpv4x35ymrm2bbs90k6c"))

(define rust-json-number-0.4.10
  (crate-source "json-number" "0.4.10"
                "10ig9in73gwd83ryal8g59ggd49p5zpp47q3dc3sxd74v0mgv7a7"))

(define rust-json-patch-4.1.0
  (crate-source "json-patch" "4.1.0"
                "147yaxmv3i4s0bdna86rgwpmqh2507fn4ighfpplaiqkw8ay807k"))

(define rust-json-syntax-0.12.5
  (crate-source "json-syntax" "0.12.5"
                "1agx0m8nv3g6sskhfcnam8g215hgw4jvwwib94pp2vgrlfmnhjh4"
                #:snippet '(delete-file-recursively "tests")))

(define rust-jsonptr-0.7.1
  (crate-source "jsonptr" "0.7.1"
                "1zk1wmr3c9v1bgqg68yl1yscnz4442zrbciv1g72pmx51dkcr8x5"))

(define rust-jsonrpc-core-18.0.0
  (crate-source "jsonrpc-core" "18.0.0"
                "1sv5m6bxyscdqg8cfzlsm8f3vks3972zc9w475l4h19dxxmggxql"))

(define rust-jsonrpc-http-server-18.0.0
  (crate-source "jsonrpc-http-server" "18.0.0"
                "1zzkq6yjpbjzg4ywr3bcb6j91hkbmpbvbgraammcxnaifbhadpp1"))

(define rust-jsonrpc-server-utils-18.0.0
  (crate-source "jsonrpc-server-utils" "18.0.0"
                "1m70y0czzn7ssz627pim7vxhmc5yi04daq5474n5fns862hxwkzs"))

(define rust-jsonrpc-stdio-server-18.0.0
  (crate-source "jsonrpc-stdio-server" "18.0.0"
                "09kcpd3fr63pshpzha0mn44g1sc3npdxc6q17pmjcws9cxkmhy38"))

(define rust-jsonrpsee-0.26.0
  (crate-source "jsonrpsee" "0.26.0"
                "0spcjvrjad6zdbfzwipcx1a6lan21gfisv232lgd52vb7vf4hgrz"))

(define rust-jsonrpsee-client-transport-0.26.0
  (crate-source "jsonrpsee-client-transport" "0.26.0"
                "160bqqcppl0c8ysq3951rwcbh9by856b9k2hrcysjgz1z0kyndng"))

(define rust-jsonrpsee-core-0.26.0
  (crate-source "jsonrpsee-core" "0.26.0"
                "1034jhhkjqg8ddzzcda3kz1rp77ynncab6zi6w8mvw01k5qrcv1i"))

(define rust-jsonrpsee-http-client-0.26.0
  (crate-source "jsonrpsee-http-client" "0.26.0"
                "1f6sqfyd2iz2p5wrfg3vr3al0xa19r5zhfpz0zh22ly8rvpys2vr"))

(define rust-jsonrpsee-types-0.26.0
  (crate-source "jsonrpsee-types" "0.26.0"
                "1mbz1mjlsmdn6yvi1rlndkks4ym2dxfaka43k3xc6g74i13gz25w"))

(define rust-jsonrpsee-wasm-client-0.26.0
  (crate-source "jsonrpsee-wasm-client" "0.26.0"
                "0g1aswlirzb7q18lv96gqykz7yg5syi8sb6qjld737vpwifqh0kr"))

(define rust-jsonrpsee-ws-client-0.26.0
  (crate-source "jsonrpsee-ws-client" "0.26.0"
                "0y9ygh2rra8gnfhlqkml9vzl23crzb93pav5q321qc05xg7cwvwv"))

(define rust-junction-1.2.0
  (crate-source "junction" "1.2.0"
                "05mxqwzxgb2aqgbq9b5lgbqq0r0nds6yx68zzhyxlhx26zbxzfvj"))

(define rust-junction-1.4.1
  (crate-source "junction" "1.4.1"
                "0isl6ilq0hp1yfh425fl9m0m593x5hfzm0w1xqaxmwhwr3yq6a34"))

(define rust-jwt-0.16.0
  (crate-source "jwt" "0.16.0"
                "0pq13h0r58n7qi0ml7d54x4i3871rjg49p1zvf29fzgyfxgjh132"))

(define rust-kasuari-0.4.11
  (crate-source "kasuari" "0.4.11"
                "0nqa4gkq9jgznnqs8yxzv200lysiny4m152zgn68abk6a08hrscg"))

(define rust-kdl-6.5.0
  (crate-source "kdl" "6.5.0"
                "07knskrxlrkrlwnrbsm4w9npygf7n7n0p37n952z97q7a1xrx8l1"))

(define rust-keyring-3.6.3
  (crate-source "keyring" "3.6.3"
                "072mzc4rk2qffdlc8c5s9h38c6fifyr9xxmsix599ra4y2pw7g7f"))

(define rust-known-folders-1.4.0
  (crate-source "known-folders" "1.4.0"
                "1p6bykp5xfw1hbhz68h9b7j23ykgih5hxnjll3izs064ld6g6qyl"))

(define rust-known-folders-1.4.1
  (crate-source "known-folders" "1.4.1"
                "19f2lyng1qcxylal1bp8550z8r7gw8shv428m7z78bvx1ybij2bp"))

(define rust-kqueue-1.1.1
  (crate-source "kqueue" "1.1.1"
                "0sjrsnza8zxr1zfpv6sa0zapd54kx9wlijrz9apqvs6wsw303hza"))

(define rust-kqueue-sys-1.0.4
  (crate-source "kqueue-sys" "1.0.4"
                "12w3wi90y4kwis4k9g6fp0kqjdmc6l00j16g8mgbhac7vbzjb5pd"))

(define rust-kstring-2.0.2
  (crate-source "kstring" "2.0.2"
                "1lfvqlqkg2x23nglznb7ah6fk3vv3y5i759h5l2151ami98gk2sm"))

(define rust-kurbo-0.13.0
  (crate-source "kurbo" "0.13.0"
                "1yrvgfqzi68wnshacgr1v6hfmahvn8i57j8b3wg7gmf0wc7yjr3m"))

(define rust-kurbo-0.8.3
  (crate-source "kurbo" "0.8.3"
                "0jgl678sygzs93lz6dr8qnpqhp24k01ay6662wxqgyqw4xnpflvs"))

(define rust-kurbo-0.9.5
  (crate-source "kurbo" "0.9.5"
                "16w4k313z8smic4zifpwnxk8alh17dncgj2r40p0ql6rdivsb1dx"))

(define rust-lab-0.11.0
  (crate-source "lab" "0.11.0"
                "13ymsn5cwl5i9pmp5mfmbap7q688dcp9a17q82crkvb784yifdmz"))

(define rust-lasso-0.7.3
  (crate-source "lasso" "0.7.3"
                "1yz92fy2zv6wslfwwf3j7lw1wxja8d91rrcwgfzv751l1ajys53f"))

(define rust-lazy-regex-3.4.2
  (crate-source "lazy-regex" "3.4.2"
                "0abvvbncsj2dzlhhxid8sknq37ik0am4affbpih9xqfygphrh60r"))

(define rust-lazy-regex-3.5.1
  (crate-source "lazy-regex" "3.5.1"
                "01zrq4jw849j1nwjaf11j7b1am5bsabxrhy30ppcir5daxl3phf5"))

(define rust-lazy-regex-3.6.0
  (crate-source "lazy-regex" "3.6.0"
                "15hlmhjh7abkvb91ac1gpw58fvfvra8s56ny8xqyrlvnjh0r3bkb"))

(define rust-lazy-regex-proc-macros-3.4.2
  (crate-source "lazy-regex-proc_macros" "3.4.2"
                "011yb7m86fj8j9rk851hc5y9q6m7vs02q4hjgr8aklc3vaqchpf3"))

(define rust-lazy-regex-proc-macros-3.5.1
  (crate-source "lazy-regex-proc_macros" "3.5.1"
                "0f2l9ppkvclc20a4ixkfq50j3h2dpaj8cg2nx966jhaxvdl5ra9j"))

(define rust-lazy-regex-proc-macros-3.6.0
  (crate-source "lazy-regex-proc_macros" "3.6.0"
                "0n23v742vgza04y9lgbk84ra6z24ky00klmjc4q7p2wx8ghw3sad"))

(define rust-lazy-static-1.5.0
  (crate-source "lazy_static" "1.5.0"
                "1zk6dqqni0193xg6iijh7i3i44sryglwgvx20spdvwk3r6sbrlmv"))

(define rust-leb128-0.2.5
  (crate-source "leb128" "0.2.5"
                "0rxxjdn76sjbrb08s4bi7m4x47zg68f71jzgx8ww7j0cnivjckl8"))

(define rust-leb128fmt-0.1.0
  (crate-source "leb128fmt" "0.1.0"
                "1chxm1484a0bly6anh6bd7a99sn355ymlagnwj3yajafnpldkv89"))

(define rust-lebe-0.5.3
  (crate-source "lebe" "0.5.3"
                "1f459clndzzm35nyd15vj5dlasyagfasp7hcgl6lh2b658rs6ybs"))

(define rust-lexical-7.0.5
  (crate-source "lexical" "7.0.5"
                "1mippccvkz9x9ab161a66xxyd9hczq26yw32rjf427zzn84s1j0v"))

(define rust-lexical-core-1.0.6
  (crate-source "lexical-core" "1.0.6"
                "1555cjyj1hb6wxh3n54cn7r55jxinxg4a13klxapx03z4xd153bx"))

(define rust-lexical-parse-float-1.0.6
  (crate-source "lexical-parse-float" "1.0.6"
                "0mpapd5cp4s5f1lsr46nq8d0fx5nkbwvbp1p06y51xfnzcrg5aaj"))

(define rust-lexical-parse-integer-1.0.6
  (crate-source "lexical-parse-integer" "1.0.6"
                "0d4v93wabi45vi759jhszrs2h6rw637grcnpdjcrrhdriygh6yls"))

(define rust-lexical-util-1.0.7
  (crate-source "lexical-util" "1.0.7"
                "05zdvc2wfhm7ndszhdsvcpxbk707amhsdmhvbpxi6kxidc9ds116"))

(define rust-lexical-write-float-1.0.6
  (crate-source "lexical-write-float" "1.0.6"
                "0qb3pgd5bbhl3g9znkk6h6mljhmlrqfvpazv2pa8hc81gk43ii2h"))

(define rust-lexical-write-integer-1.0.6
  (crate-source "lexical-write-integer" "1.0.6"
                "1pql9sn4xkz9rpxxjry8jax5qd0270sssz1pjrbjspa732k53620"))

(define rust-libbz2-rs-sys-0.2.2
  (crate-source "libbz2-rs-sys" "0.2.2"
                "1xz88pa6xc372kjnr9gv4qaz5myjna9d7db5a2a7sk142md58jic"))

(define rust-libc-0.2.159
  (crate-source "libc" "0.2.159"
                "1i9xpia0hn1y8dws7all8rqng6h3lc8ymlgslnljcvm376jrf7an"))

(define rust-libc-0.2.169
  (crate-source "libc" "0.2.169"
                "02m253hs8gw0m1n8iyrsc4n15yzbqwhddi7w1l0ds7i92kdsiaxm"))

(define rust-libc-0.2.175
  (crate-source "libc" "0.2.175"
                "0hw5sb3gjr0ivah7s3fmavlpvspjpd4mr009abmam2sr7r4sx0ka"))

(define rust-libc-0.2.177
  (crate-source "libc" "0.2.177"
                "0xjrn69cywaii1iq2lib201bhlvan7czmrm604h5qcm28yps4x18"))

(define rust-libc-0.2.178
  (crate-source "libc" "0.2.178"
                "1490yks6mria93i3xdva1gm05cjz824g14mbv0ph32lxma6kvj9p"))

(define rust-libc-0.2.180
  (crate-source "libc" "0.2.180"
                "1z2n7hl10fnk1xnv19ahhqxwnb4qi9aclnl6gigim2aaahw5mhxw"))

(define rust-libc-0.2.182
  (crate-source "libc" "0.2.182"
                "04k1w1mq9f4cxv520dbr5xw1i7xkbc9fcrvaggyjy25jdkdvl038"))

(define rust-libc-0.2.183
  (crate-source "libc" "0.2.183"
                "17c9gyia7rrzf9gsssvk3vq9ca2jp6rh32fsw6ciarpn5djlddmm"))

(define rust-libcrux-intrinsics-0.0.4
  (crate-source "libcrux-intrinsics" "0.0.4"
                "0cln9dcl8rxrhqs80a9r0xi0q7209vg2dzjlci8xg7ancvpyg7mw"))

(define rust-libcrux-ml-kem-0.0.4
  (crate-source "libcrux-ml-kem" "0.0.4"
                "1arlcflyikg8xnypshs1k3jz49x4qi4wf9h9r4pbs4dzhs0aidjb"))

(define rust-libcrux-platform-0.0.2
  (crate-source "libcrux-platform" "0.0.2"
                "0y07ih2kzmyww43a4f108q7dnzfnzffzd4i07dd33sknm9cd10nv"))

(define rust-libcrux-secrets-0.0.4
  (crate-source "libcrux-secrets" "0.0.4"
                "01y35sgacgcni02a9lpnrjyz7pwsr7js7gn31prc0awzpkvbnkbf"))

(define rust-libcrux-sha3-0.0.4
  (crate-source "libcrux-sha3" "0.0.4"
                "0qn944hajm9gr857ymqj9a3gpw9jzv7lfmvd9655piyick3vw014"))

(define rust-libcrux-traits-0.0.4
  (crate-source "libcrux-traits" "0.0.4"
                "0d6hmni134258w9is81kvqxbvrg9z9xi4d8fwjwzcq6qg67dbpws"))

(define rust-libdbus-sys-0.2.7
  (crate-source "libdbus-sys" "0.2.7"
                "0hzhq0dz6lfzmhsym9m95cfhjzrwq74qdg85xkpg2012sj4lg31j"
                #:snippet '(delete-file-recursively "vendor")))

(define rust-libfuzzer-sys-0.4.12
  (crate-source "libfuzzer-sys" "0.4.12"
                "13ghagfsynmqda1pkpalila6kf0llqxh3214ynzi5knqgldnhapi"
                #:snippet '(delete-file-recursively "libfuzzer")))

(define rust-libfuzzer-sys-0.4.9
  (crate-source "libfuzzer-sys" "0.4.9"
                "0xfwg8shqvysl2bma2lyfcswbbdljajphflp795diwhc80nzay6g"
                #:snippet '(delete-file-recursively "libfuzzer")))

(define rust-libgit2-sys-0.18.3+1.9.2
  (crate-source "libgit2-sys" "0.18.3+1.9.2"
                "11rlbyihj3k35mnkxxz4yvsnlx33a4r9srl66c5vp08pp72arcy9"
                #:snippet '(delete-file-recursively "libgit2")))

(define rust-libloading-0.7.4
  (crate-source "libloading" "0.7.4"
                "17wbccnjvhjd9ibh019xcd8kjvqws8lqgq86lqkpbgig7gyq0wxn"
                #:snippet '(delete-file-recursively "tests")))

(define rust-libloading-0.8.9
  (crate-source "libloading" "0.8.9"
                "0mfwxwjwi2cf0plxcd685yxzavlslz7xirss3b9cbrzyk4hv1i6p"
                #:snippet '(delete-file-recursively "tests")))

(define rust-libloading-0.9.0
  (crate-source "libloading" "0.9.0"
                "0q4bvhp4kqy2v3bw4cn2bmyq73hskqd1ansa9125gfq5x0ns4k3m"
                #:snippet '(delete-file-recursively "tests")))

(define rust-libm-0.2.15
  (crate-source "libm" "0.2.15"
                "1plpzf0p829viazdj57yw5dhmlr8ywf3apayxc2f2bq5a6mvryzr"))

(define rust-libm-0.2.16
  (crate-source "libm" "0.2.16"
                "10brh0a3qjmbzkr5mf5xqi887nhs5y9layvnki89ykz9xb1wxlmn"))

(define rust-libmimalloc-sys-0.1.43
  (crate-source "libmimalloc-sys" "0.1.43"
                "0kbdw7d5vp7v70n8l6w3mvm6dbd3l50zdqnvh4biq9fyx5kwv25z"
                #:snippet
                '(begin
                   (delete-file-recursively "c_src")
                   (delete-file "build.rs")
                   (with-output-to-file "build.rs"
                     (lambda _
                       (format #t "fn main() {~@
                        println!(\"cargo:rustc-link-lib=mimalloc\");~@
                        }~%"))))))

(define rust-libmimalloc-sys-0.1.44
  (crate-source "libmimalloc-sys" "0.1.44"
                "0w4q14nfpvwa8q4ygz72syd1cv3rj4nmhz1mqxmzr7gj43n4yzv6"
                #:snippet
                '(begin
                   (delete-file-recursively "c_src")
                   (delete-file "build.rs")
                   (with-output-to-file "build.rs"
                     (lambda _
                       (format #t "fn main() {~@
                        println!(\"cargo:rustc-link-lib=mimalloc\");~@
                        }~%"))))))

(define rust-libnghttp2-sys-0.1.11+1.64.0
  (crate-source "libnghttp2-sys" "0.1.11+1.64.0"
                "1i0klzhn5s5y2v0am948qrk2wj7sfzakknhrf7xcyrviibj28v0v"
                #:snippet
                '(begin
                   (delete-file-recursively "nghttp2")
                   (delete-file "build.rs")
                   (with-output-to-file "build.rs"
                     (lambda _
                       (format #t "fn main() {~@
                        println!(\"cargo:rustc-link-lib=nghttp2\");~@
                        }~%"))))))

(define rust-libredox-0.1.10
  (crate-source "libredox" "0.1.10"
                "1jswil4ai90s4rh91fg8580x8nikni1zl3wnch4h01nvidqpwvs1"))

(define rust-libredox-0.1.12
  (crate-source "libredox" "0.1.12"
                "05h6fb2y05h74zwaafmnf7gv3bxilzp7syqlfzw524w55kh9a2rx"))

(define rust-libredox-0.1.14
  (crate-source "libredox" "0.1.14"
                "02p3pxlqf54znf1jhiyyjs0i4caf8ckrd5l8ygs4i6ba3nfy6i0p"))

(define rust-libredox-0.1.6
  (crate-source "libredox" "0.1.6"
                "1h43psqhnqciwlg1c8jwryvxxdyr4sqxh1mrmm4f9pi8jd5mk224"))

(define rust-libsqlite3-sys-0.30.1
  (crate-source "libsqlite3-sys" "0.30.1"
                "0jcikvgbj84xc7ikdmpc8m4y5lyqgrb9aqblphwk67kv95xgp69f"
                #:snippet
                '(for-each delete-file
                           (append
                            (find-files "sqlcipher" "\\.(c|h)$")
                            (find-files "sqlite3" "\\.(c|h)$")))))

(define rust-libssh2-sys-0.3.1
  (crate-source "libssh2-sys" "0.3.1"
                "1f8i31h3666rl6sq7v64ajdq03hmylkh6c1vaf9828aaml2ly3i2"
                #:snippet '(delete-file-recursively "libssh2")))

(define rust-libz-rs-sys-0.5.1
  (crate-source "libz-rs-sys" "0.5.1"
                "08a2grn3bp05696pd27s6kmq1icnbzffizl0nihic8m26y2phahp"))

(define rust-libz-sys-1.1.23
  (crate-source "libz-sys" "1.1.23"
                "1xy0l46gmhfyk28r9pm7njl0h7dh8l2vpiqw67kn043pyfxiil8m"
                #:snippet '(for-each delete-file-recursively '("src/zlib" "src/zlib-ng"))))

(define rust-line-clipping-0.3.5
  (crate-source "line-clipping" "0.3.5"
                "0jlakbyjc5sh4j2lx2glyjar3wqq9mqifkdzbhvhkgyxk17f8kaz"))

(define rust-line-ending-1.5.1
  (crate-source "line-ending" "1.5.1"
                "1w9k3bfycgw4kwigh44h8knkrb9ghbjbgi7xlcxpp6xk4chmjkl3"))

(define rust-linked-hash-map-0.5.6
  (crate-source "linked-hash-map" "0.5.6"
                "03vpgw7x507g524nx5i1jf5dl8k3kv0fzg8v3ip6qqwbpkqww5q7"))

(define rust-linux-raw-sys-0.11.0
  (crate-source "linux-raw-sys" "0.11.0"
                "0fghx0nn8nvbz5yzgizfcwd6ap2pislp68j8c1bwyr6sacxkq7fz"))

(define rust-linux-raw-sys-0.12.1
  (crate-source "linux-raw-sys" "0.12.1"
                "0lwasljrqxjjfk9l2j8lyib1babh2qjlnhylqzl01nihw14nk9ij"))

(define rust-linux-raw-sys-0.4.14
  (crate-source "linux-raw-sys" "0.4.14"
                "12gsjgbhhjwywpqcrizv80vrp7p7grsz5laqq773i33wphjsxcvq"))

(define rust-linux-raw-sys-0.4.15
  (crate-source "linux-raw-sys" "0.4.15"
                "1aq7r2g7786hyxhv40spzf2nhag5xbw2axxc1k8z5k1dsgdm4v6j"))

(define rust-linux-raw-sys-0.9.4
  (crate-source "linux-raw-sys" "0.9.4"
                "04kyjdrq79lz9ibrf7czk6cv9d3jl597pb9738vzbsbzy1j5i56d"))

(define rust-litemap-0.8.0
  (crate-source "litemap" "0.8.0"
                "0mlrlskwwhirxk3wsz9psh6nxcy491n0dh8zl02qgj0jzpssw7i4"))

(define rust-litemap-0.8.1
  (crate-source "litemap" "0.8.1"
                "0xsy8pfp9s802rsj1bq2ys2kbk1g36w5dr3gkfip7gphb5x60wv3"))

(define rust-litrs-1.0.0
  (crate-source "litrs" "1.0.0"
                "14p0kzzkavnngvybl88nvfwv031cc2qx4vaxpfwsiifm8grdglqi"))

(define rust-lock-api-0.4.12
  (crate-source "lock_api" "0.4.12"
                "05qvxa6g27yyva25a5ghsg85apdxkvr77yhkyhapj6r8vnf8pbq7"))

(define rust-lock-api-0.4.13
  (crate-source "lock_api" "0.4.13"
                "0rd73p4299mjwl4hhlfj9qr88v3r0kc8s1nszkfmnq2ky43nb4wn"))

(define rust-lock-api-0.4.14
  (crate-source "lock_api" "0.4.14"
                "0rg9mhx7vdpajfxvdjmgmlyrn20ligzqvn8ifmaz7dc79gkrjhr2"))

(define rust-lockfree-object-pool-0.1.6
  (crate-source "lockfree-object-pool" "0.1.6"
                "0bjm2g1g1avab86r02jb65iyd7hdi35khn1y81z4nba0511fyx4k"))

(define rust-locspan-0.8.2
  (crate-source "locspan" "0.8.2"
                "180029rmaz68a5prla2fxdfmxx91yd5r94i06na8xj7szi4h929k"))

(define rust-locspan-derive-0.6.0
  (crate-source "locspan-derive" "0.6.0"
                "06lnqh8wrpnxb6kghjzfyfh3c4sq75bc0q0zr8lkv6h47ci932g8"))

(define rust-log-0.4.22
  (crate-source "log" "0.4.22"
                "093vs0wkm1rgyykk7fjbqp2lwizbixac1w52gv109p5r4jh0p9x7"))

(define rust-log-0.4.25
  (crate-source "log" "0.4.25"
                "17ydv5zhfv1zzygy458bmg3f3jx1vfziv9d74817w76yhfqgbjq4"))

(define rust-log-0.4.27
  (crate-source "log" "0.4.27"
                "150x589dqil307rv0rwj0jsgz5bjbwvl83gyl61jf873a7rjvp0k"))

(define rust-log-0.4.28
  (crate-source "log" "0.4.28"
                "0cklpzrpxafbaq1nyxarhnmcw9z3xcjrad3ch55mmr58xw2ha21l"))

(define rust-log-0.4.29
  (crate-source "log" "0.4.29"
                "15q8j9c8g5zpkcw0hnd6cf2z7fxqnvsjh3rw5mv5q10r83i34l2y"))

(define rust-logos-0.12.1
  (crate-source "logos" "0.12.1"
                "1w82qm3hck5cr6ax3j3yzrpf4zzbffahz126ahyqwyn6h8b072xz"))

(define rust-logos-derive-0.12.1
  (crate-source "logos-derive" "0.12.1"
                "0v295x78vcskab88hshl530w9d1vn61cmlaic4d6dydsila4kn51"))

(define rust-loom-0.5.6
  (crate-source "loom" "0.5.6"
                "1x9hmiv00ir79kypcg0jdw0j0fkd3ymq6rpv6pli6q5qifrfql7z"))

(define rust-loop9-0.1.5
  (crate-source "loop9" "0.1.5"
                "0qphc1c0cbbx43pwm6isnwzwbg6nsxjh7jah04n1sg5h4p0qgbhg"))

(define rust-lru-0.12.5
  (crate-source "lru" "0.12.5"
                "0f1a7cgqxbyhrmgaqqa11m3azwhcc36w0v5r4izgbhadl3sg8k13"))

(define rust-lru-0.16.2
  (crate-source "lru" "0.16.2"
                "03x2rmjg1zjb4yl5460raldn7bxr6zpn0f929b6wjg8qzi31n1cn"))

(define rust-lru-0.16.3
  (crate-source "lru" "0.16.3"
                "14z5yxcp3f63lgw8yxr486g9yz7cfqbmkadfwgw36vy0jbslgp51"))

(define rust-lru-cache-0.1.2
  (crate-source "lru-cache" "0.1.2"
                "071viv6g2p3akwqmfb3c8vsycs5n7kr17b70l7la071jv0d4zqii"))

(define rust-lru-slab-0.1.2
  (crate-source "lru-slab" "0.1.2"
                "0m2139k466qj3bnpk66bwivgcx3z88qkxvlzk70vd65jq373jaqi"))

(define rust-lsp-types-0.94.1
  (crate-source "lsp-types" "0.94.1"
                "18aym1qfgyaf9f9504yz911gssck5rv190izzr3hdqbal12gssy6"))

(define rust-lua-src-550.0.0
  (crate-source "lua-src" "550.0.0"
                "1yx40j02a0835z2q95iz7r1n7l97va43l022ryywj1k8w65dqdp8"))

(define rust-luajit-src-210.6.6+707c12b
  (crate-source "luajit-src" "210.6.6+707c12b"
                "159jlsf39jv6957rfhrxlv8sbmyhvdjwfnvzmqk0ag85shjwjv58"))

(define rust-lzma-rs-0.3.0
  (crate-source "lzma-rs" "0.3.0"
                "0phif4pnjrn28zcxgz3a7z86hhx5gdajmkrndfw4vrkahd682zi9"))

(define rust-lzma-rust-0.1.7
  (crate-source "lzma-rust" "0.1.7"
                "0q96pl4wfd4hsdpkidrgv5bkk40f4xwzzsbisr2a2xbxpnxv5ajv"))

(define rust-lzma-rust2-0.15.7
  (crate-source "lzma-rust2" "0.15.7"
                "0sgxkxl3cdjyn6zvl6r8hj9rnl8bh8g41qshg7c00qw0b0z38w0n"))

(define rust-lzma-sys-0.1.20
  (crate-source "lzma-sys" "0.1.20"
                "09sxp20waxyglgn3cjz8qjkspb3ryz2fwx4rigkwvrk46ymh9njz"
                #:snippet
                '(begin
                   (delete-file-recursively "xz-5.2")
                   (substitute* "build.rs"
                     (("(want_static = ).*" _ prefix)
                      (string-append prefix "false;\n"))))))

(define rust-mac-address-1.1.8
  (crate-source "mac_address" "1.1.8"
                "00r3n18mxglq1dzshnm0vxk1fgsp3c2hd08w6hfcqdp8ymmv5bn0"))

(define rust-mach2-0.4.3
  (crate-source "mach2" "0.4.3"
                "0i6vcnbq5v51whgyidzhf7cbxqrmj2nkw8z0m2ib02rc60mjhh6n"))

(define rust-mailparse-0.16.1
  (crate-source "mailparse" "0.16.1"
                "0bzdd3yliadzjnirb4g0jwz7j3k2yds02fzb2ib1m0ybvnbrm0b0"))

(define rust-markdown-1.0.0
  (crate-source "markdown" "1.0.0"
                "1sqxbclkxw615kcwglcisda1dcw8cfaa30z7sa16lhfwrbrbijm5"))

(define rust-marked-yaml-0.8.0
  (crate-source "marked-yaml" "0.8.0"
                "1yhmx7j9gf6ywgr5x1zy0gpsaqgym87in5l3x7ycrzx8cr7cyxis"))

(define rust-match-cfg-0.1.0
  (crate-source "match_cfg" "0.1.0"
                "1r5j3zqc3qr8ybcx95bk8q57mkizmgmffj5lmicd4i8d9riyigpz"))

(define rust-matchers-0.1.0
  (crate-source "matchers" "0.1.0"
                "0n2mbk7lg2vf962c8xwzdq96yrc9i0p8dbmm4wa1nnkcp1dhfqw2"))

(define rust-matchers-0.2.0
  (crate-source "matchers" "0.2.0"
                "1sasssspdj2vwcwmbq3ra18d3qniapkimfcbr47zmx6750m5llni"))

(define rust-matchit-0.7.3
  (crate-source "matchit" "0.7.3"
                "156bgdmmlv4crib31qhgg49nsjk88dxkdqp80ha2pk2rk6n6ax0f"))

(define rust-matchit-0.8.4
  (crate-source "matchit" "0.8.4"
                "1hzl48fwq1cn5dvshfly6vzkzqhfihya65zpj7nz7lfx82mgzqa7"))

(define rust-matchit-0.8.6
  (crate-source "matchit" "0.8.6"
                "1y9fb1bndpy5hsgz50cwc0vs844k7gqjnd23mqah45sf1kg6m4ig"))

(define rust-maybe-async-0.2.10
  (crate-source "maybe-async" "0.2.10"
                "04fvg2ywb2p9dzf7i35xqfibxc05k1pirv36jswxcqg3qw82ryaw"))

(define rust-maybe-rayon-0.1.1
  (crate-source "maybe-rayon" "0.1.1"
                "06cmvhj4n36459g327ng5dnj8d58qs472pv5ahlhm7ynxl6g78cf"))

(define rust-md-5-0.10.6
  (crate-source "md-5" "0.10.6"
                "1kvq5rnpm4fzwmyv5nmnxygdhhb2369888a06gdc9pxyrzh7x7nq"
                #:snippet '(delete-file-recursively "tests")))

(define rust-md5-0.7.0
  (crate-source "md5" "0.7.0"
                "0wcps37hrhz59fkhf8di1ppdnqld6l1w5sdy7jp7p51z0i4c8329"))

(define rust-memchr-2.7.4
  (crate-source "memchr" "2.7.4"
                "18z32bhxrax0fnjikv475z7ii718hq457qwmaryixfxsl2qrmjkq"))

(define rust-memchr-2.7.6
  (crate-source "memchr" "2.7.6"
                "0wy29kf6pb4fbhfksjbs05jy2f32r2f3r1ga6qkmpz31k79h0azm"))

(define rust-memchr-2.8.0
  (crate-source "memchr" "2.8.0"
                "0y9zzxcqxvdqg6wyag7vc3h0blhdn7hkq164bxyx2vph8zs5ijpq"))

(define rust-memmap2-0.5.10
  (crate-source "memmap2" "0.5.10"
                "09xk415fxyl4a9pgby4im1v2gqlb5lixpm99dczkk30718na9yl3"))

(define rust-memmap2-0.8.0
  (crate-source "memmap2" "0.8.0"
                "1vf3djv9s917fbvw5vclllpl22g12iph6cz11gn57ndhxwya19a3"))

(define rust-memmap2-0.9.10
  (crate-source "memmap2" "0.9.10"
                "1qz0n4ch68pz2mp07sdwnk27imdjjqy6aqir3hp9j4g0iw19hh3i"))

(define rust-memmap2-0.9.7
  (crate-source "memmap2" "0.9.7"
                "0a1d05ci4z7bppkdmsf5j1inlgp9sx0jphg50pn4qwrx62nmhds8"))

(define rust-memmap2-0.9.9
  (crate-source "memmap2" "0.9.9"
                "146lfx0mpib44wvws6hibahm4h2w867bzwsc6zhmi9p0l3j36hbl"))

(define rust-memmem-0.1.1
  (crate-source "memmem" "0.1.1"
                "05ccifqgxdfxk6yls41ljabcccsz3jz6549l1h3cwi17kr494jm6"))

(define rust-memoffset-0.9.1
  (crate-source "memoffset" "0.9.1"
                "12i17wh9a9plx869g7j4whf62xw68k5zd4k0k5nh6ys5mszid028"))

(define rust-miette-5.10.0
  (crate-source "miette" "5.10.0"
                "0vl5qvl3bgha6nnkdl7kiha6v4ypd6d51wyc4q1bvdpamr75ifsr"))

(define rust-miette-7.6.0
  (crate-source "miette" "7.6.0"
                "1dwjnnpcff4jzpf5ns1m19di2p0n5j31zmjv5dskrih7i3nfz62z"))

(define rust-miette-arborium-2.6.1
  (crate-source "miette-arborium" "2.6.1"
                "1n9a842z8an9idcwqv330q005l0v8vvapxm3nvpvgk6md5vgpdm7"))

(define rust-miette-derive-5.10.0
  (crate-source "miette-derive" "5.10.0"
                "0p33msrngkxlp5ajm8nijamii9vcwwpy8gfh4m53qnmrc0avrrs9"))

(define rust-miette-derive-7.6.0
  (crate-source "miette-derive" "7.6.0"
                "12w13a67n2cc37nzidvv0v0vrvf4rsflzxz6slhbn3cm9rqjjnyv"))

(define rust-mimalloc-0.1.47
  (crate-source "mimalloc" "0.1.47"
                "0h5wyqdywhgrpbbgknv9iwazf885fvv20vzhcibsz58y22z1qydi"))

(define rust-mimalloc-0.1.48
  (crate-source "mimalloc" "0.1.48"
                "1n2gi51zb6jhr2d154sisymgxhyr58cvkjwb53pz8x2cnsj6dvp1"))

(define rust-mime-0.3.17
  (crate-source "mime" "0.3.17"
                "16hkibgvb9klh0w0jk5crr5xv90l3wlf77ggymzjmvl1818vnxv8"))

(define rust-mime-guess-2.0.5
  (crate-source "mime_guess" "2.0.5"
                "03jmg3yx6j39mg0kayf7w4a886dl3j15y8zs119zw01ccy74zi7p"))

(define rust-minijinja-2.15.1
  (crate-source "minijinja" "2.15.1"
                "0id2qb615q0njr8xbc718h8v1m02vaz4chlnyfq9yxzhnrmn2ydl"))

(define rust-minimad-0.13.1
  (crate-source "minimad" "0.13.1"
                "1lj5szpri8hjf38qrmg0i7vabp9b1rwakm5nly86a63d484dgid9"))

(define rust-minimal-lexical-0.2.1
  (crate-source "minimal-lexical" "0.2.1"
                "16ppc5g84aijpri4jzv14rvcnslvlpphbszc7zzp6vfkddf4qdb8"))

(define rust-minisign-verify-0.2.4
  (crate-source "minisign-verify" "0.2.4"
                "0hsdqhkj9m93vp72p9pl1sl9cajh97pa8xj6yprgb8i36v8zsmp8"))

(define rust-miniz-oxide-0.8.0
  (crate-source "miniz_oxide" "0.8.0"
                "1wadxkg6a6z4lr7kskapj5d8pxlx7cp1ifw4daqnkzqjxych5n72"))

(define rust-miniz-oxide-0.8.3
  (crate-source "miniz_oxide" "0.8.3"
                "093r1kd1r9dyf05cbvsibgmh96pxp3qhzfvpd6f15bpggamjqh5q"))

(define rust-miniz-oxide-0.8.9
  (crate-source "miniz_oxide" "0.8.9"
                "05k3pdg8bjjzayq3rf0qhpirq9k37pxnasfn4arbs17phqn6m9qz"))

(define rust-mio-1.0.2
  (crate-source "mio" "1.0.2"
                "1v1cnnn44awxbcfm4zlavwgkvbyg7gp5zzjm8mqf1apkrwflvq40"))

(define rust-mio-1.0.4
  (crate-source "mio" "1.0.4"
                "073n3kam3nz8j8had35fd2nn7j6a33pi3y5w3kq608cari2d9gkq"))

(define rust-mio-1.1.0
  (crate-source "mio" "1.1.0"
                "0wr816q3jrjwiajvw807lgi540i9s6r78a5fx4ycz3nwhq03pn39"))

(define rust-mio-1.1.1
  (crate-source "mio" "1.1.1"
                "1z2phpalqbdgihrcjp8y09l3kgq6309jnhnr6h11l9s7mnqcm6x6"))

(define rust-mio-1.2.0
  (crate-source "mio" "1.2.0"
                "1hanrh4fwsfkdqdaqfidz48zz1wdix23zwn3r2x78am0garfbdsh"))

(define rust-miow-0.6.1
  (crate-source "miow" "0.6.1"
                "023g6jamln6hmspcllgrm99ri38ypbm8w945jh36579hgb9zlssk"))

(define rust-mlua-0.11.6
  (crate-source "mlua" "0.11.6"
                "1avghh274kzbcz6y9rjpwzp69i82scfhcyihs5bfxrlwlk7nmlyc"))

(define rust-mlua-derive-0.11.0
  (crate-source "mlua_derive" "0.11.0"
                "1cnfvd2pbiwj56xc0zggld7jhjqxgklm0cjl1fsv6kjca7gdsns6"))

(define rust-mlua-sys-0.10.0
  (crate-source "mlua-sys" "0.10.0"
                "1j6zqgr8agiv21gfqflxnjr9xcx35ym91za9wbn2f0jqqxzkl70g"))

(define rust-mockito-1.7.2
  (crate-source "mockito" "1.7.2"
                "1h4jpghvhgcyybqbvhxkzjpq4sjl49n4q9vbqk7ikarcf4c0d0lh"
                #:snippet '(delete-file-recursively "tests/files")))

(define rust-monch-0.5.0
  (crate-source "monch" "0.5.0"
                "1shy00250d4ck00c6ilmbnmsg2mnk79qn4qkxbn2l54qzwrinb5m"
                #:snippet '(delete-file "monch.apng")))

(define rust-moxcms-0.7.11
  (crate-source "moxcms" "0.7.11"
                "15qa5znj029i7677l0hdv0lwmjggrg920bhjgs3cjvydb72mg5dc"))

(define rust-moxcms-0.8.0
  (crate-source "moxcms" "0.8.0"
                "1pqaavm37zzkr87q4qlhfr8f46dzwdbqa9kylxzi2g5vmr1zdr84"))

(define rust-multimap-0.10.1
  (crate-source "multimap" "0.10.1"
                "1150lf0hjfjj4ksb8s3y0hl7a2nqzqlbh0is7vdym2iyjfrfr1qx"))

(define rust-munge-0.4.5
  (crate-source "munge" "0.4.5"
                "1cawc8qsn2pdsgvqdsdp99j6ppqxsjlir7dqqm7bgyw0md7i9klw"))

(define rust-munge-0.4.7
  (crate-source "munge" "0.4.7"
                "032sj47l2174dirkjkhi18x92wlgdqdld4b4l5n9bfly4lgl05sy"))

(define rust-munge-macro-0.4.5
  (crate-source "munge_macro" "0.4.5"
                "18cjjcaf00b1jxnq4iy486r8313p6gasimimypywnwcrbg6zjjjp"))

(define rust-munge-macro-0.4.7
  (crate-source "munge_macro" "0.4.7"
                "0cgrm4q8a6qm0802d08pacbv2mpcq4c47hrxc3avannlrdfg4s25"))

(define rust-nanoid-0.4.0
  (crate-source "nanoid" "0.4.0"
                "1n5l5xig5zcinh41bb4p0rzam8gxic02qpngnylb3d8pq3g01yiz"))

(define rust-native-tls-0.2.12
  (crate-source "native-tls" "0.2.12"
                "0rkl65z70n7sy4d5w0qa99klg1hr43wx6kcprk4d2n9xr2r4wqd8"))

(define rust-native-tls-0.2.14
  (crate-source "native-tls" "0.2.14"
                "03hga800x8bzkp8h7frnm7yp545dwwawgmaq673vx7byk1139pl7"))

(define rust-native-tls-0.2.18
  (crate-source "native-tls" "0.2.18"
                "1wmv0g5p6jwyyslyw88w5fv9kc9qvjd1hi2d4sfl4qm19vhh0ma6"))

(define rust-ndk-context-0.1.1
  (crate-source "ndk-context" "0.1.1"
                "12sai3dqsblsvfd1l1zab0z6xsnlha3xsfl7kagdnmj3an3jvc17"))

(define rust-net2-0.2.39
  (crate-source "net2" "0.2.39"
                "1b1lxvs192xsvqnszcz7dn4dw3fsvzxnc23qvq39scx26s068fxi"))

(define rust-netrc-rs-0.1.2
  (crate-source "netrc-rs" "0.1.2"
                "0dmq37j4a9d9d4vcfpm3s4gcsrpd0k87nji38s15wy4cpkxp0aga"))

(define rust-netstat2-0.9.1
  (crate-source "netstat2" "0.9.1"
                "07vn0df42v163xdpwziw9f8fvsmsxiv19myslpr2pz9hs953zahg"))

(define rust-new-debug-unreachable-1.0.6
  (crate-source "new_debug_unreachable" "1.0.6"
                "11phpf1mjxq6khk91yzcbd3ympm78m3ivl7xg6lg2c0lf66fy3k5"))

(define rust-nibble-vec-0.1.0
  (crate-source "nibble_vec" "0.1.0"
                "0hsdp3s724s30hkqz74ky6sqnadhp2xwcj1n1hzy4vzkz4yxi9bp"))

(define rust-nix-0.28.0
  (crate-source "nix" "0.28.0"
                "1r0rylax4ycx3iqakwjvaa178jrrwiiwghcw95ndzy72zk25c8db"
                #:snippet '(delete-file-recursively "test")))

(define rust-nix-0.29.0
  (crate-source "nix" "0.29.0"
                "0ikvn7s9r2lrfdm3mx1h7nbfjvcc6s9vxdzw7j5xfkd2qdnp9qki"
                #:snippet '(delete-file-recursively "test")))

(define rust-nix-0.30.1
  (crate-source "nix" "0.30.1"
                "1dixahq9hk191g0c2ydc0h1ppxj0xw536y6rl63vlnp06lx3ylkl"))

(define rust-nix-0.31.1
  (crate-source "nix" "0.31.1"
                "0rjvhqknrwgjh8acxvvs4hsl4gkjh8lxpvdsd2daf2qyf7z7qpi2"))

(define rust-no-std-net-0.6.0
  (crate-source "no-std-net" "0.6.0"
                "0ravflgyh0q2142gjdz9iav5yqci3ga7gbnk4mmfcnqkrq54lya3"))

(define rust-nom-7.1.3
  (crate-source "nom" "7.1.3"
                "0jha9901wxam390jcf5pfa0qqfrgh8li787jx2ip0yk5b8y9hwyj"))

(define rust-nom-8.0.0
  (crate-source "nom" "8.0.0"
                "01cl5xng9d0gxf26h39m0l8lprgpa00fcc75ps1yzgbib1vn35yz"))

(define rust-nom-language-0.1.0
  (crate-source "nom-language" "0.1.0"
                "0abbzawam1nh75igvyn1vh5pgxgzm0wqj2y9jbpxmzhv8mdvrqid"))

(define rust-noop-proc-macro-0.3.0
  (crate-source "noop_proc_macro" "0.3.0"
                "1j2v1c6ric4w9v12h34jghzmngcwmn0hll1ywly4h6lcm4rbnxh6"))

(define rust-normalize-line-endings-0.3.0
  (crate-source "normalize-line-endings" "0.3.0"
                "1gp52dfn2glz26a352zra8h04351icf0fkqzw1shkwrgh1vpz031"))

(define rust-notify-8.2.0
  (crate-source "notify" "8.2.0"
                "1hrb83451vm5cpjw83nz5skgwjg5ara28zq8nxsqbzsif690fgad"))

(define rust-notify-debouncer-full-0.7.0
  (crate-source "notify-debouncer-full" "0.7.0"
                "00mkvfh0z2hi8ql8fa4k6zh6vlhjk43xc14d4cr9kg7ykhbljay0"))

(define rust-notify-types-2.0.0
  (crate-source "notify-types" "2.0.0"
                "0pcjm3wnvb7pvzw6mn89csv64ip0xhx857kr8jic5vddi6ljc22y"))

(define rust-notify-types-2.1.0
  (crate-source "notify-types" "2.1.0"
                "0yj710mxd4lsaz4hq7601mh6xb02awb8hg4z6lvh76ik1vpczf22"))

(define rust-nt-time-0.8.1
  (crate-source "nt-time" "0.8.1"
                "1dblng8mb8yxjk3y60yi27a2xd1zri55isvbwqq8ika797k1kr1d"))

(define rust-ntapi-0.4.1
  (crate-source "ntapi" "0.4.1"
                "1r38zhbwdvkis2mzs6671cm1p6djgsl49i7bwxzrvhwicdf8k8z8"))

(define rust-ntapi-0.4.3
  (crate-source "ntapi" "0.4.3"
                "1bl0d73avwla7laa4pkqvzvifjbs0avg65w01zxjydgx3likbcy3"))

(define rust-nu-ansi-term-0.46.0
  (crate-source "nu-ansi-term" "0.46.0"
                "115sywxh53p190lyw97alm14nc004qj5jm5lvdj608z84rbida3p"))

(define rust-nu-ansi-term-0.50.1
  (crate-source "nu-ansi-term" "0.50.1"
                "16a3isvbxx8pa3lk71h3cq2fsx2d17zzq42j4mhpxy81gl2qx8nl"))

(define rust-nu-ansi-term-0.50.3
  (crate-source "nu-ansi-term" "0.50.3"
                "1ra088d885lbd21q1bxgpqdlk1zlndblmarn948jz2a40xsbjmvr"))

(define rust-nucleo-0.5.0
  (crate-source "nucleo" "0.5.0"
                "1m1rq0cp02hk31z7jsn2inqcpy9a1j8gfvxcqm32c74jji6ayqjj"))

(define rust-nucleo-matcher-0.3.1
  (crate-source "nucleo-matcher" "0.3.1"
                "11dc5kfin1n561qdcg0x9aflvw876a8vldmqjhs5l6ixfcwgacxz"))

(define rust-num-0.4.3
  (crate-source "num" "0.4.3"
                "08yb2fc1psig7pkzaplm495yp7c30m4pykpkwmi5bxrgid705g9m"))

(define rust-num-bigint-0.4.6
  (crate-source "num-bigint" "0.4.6"
                "1f903zd33i6hkjpsgwhqwi2wffnvkxbn6rv4mkgcjcqi7xr4zr55"))

(define rust-num-bigint-dig-0.8.6
  (crate-source "num-bigint-dig" "0.8.6"
                "1dxh3d8pzjc5k0kpy8gy2qhhhqs7zw8a7m564zl3ib8gcjkdsqg6"))

(define rust-num-complex-0.4.6
  (crate-source "num-complex" "0.4.6"
                "15cla16mnw12xzf5g041nxbjjm9m85hdgadd5dl5d0b30w9qmy3k"))

(define rust-num-conv-0.1.0
  (crate-source "num-conv" "0.1.0"
                "1ndiyg82q73783jq18isi71a7mjh56wxrk52rlvyx0mi5z9ibmai"))

(define rust-num-conv-0.2.0
  (crate-source "num-conv" "0.2.0"
                "0l4hj7lp8zbb9am4j3p7vlcv47y9bbazinvnxx9zjhiwkibyr5yg"))

(define rust-num-cpus-1.17.0
  (crate-source "num_cpus" "1.17.0"
                "0fxjazlng4z8cgbmsvbzv411wrg7x3hyxdq8nxixgzjswyylppwi"))

(define rust-num-derive-0.3.3
  (crate-source "num-derive" "0.3.3"
                "0gbl94ckzqjdzy4j8b1p55mz01g6n1l9bckllqvaj0wfz7zm6sl7"))

(define rust-num-derive-0.4.2
  (crate-source "num-derive" "0.4.2"
                "00p2am9ma8jgd2v6xpsz621wc7wbn1yqi71g15gc3h67m7qmafgd"))

(define rust-num-integer-0.1.46
  (crate-source "num-integer" "0.1.46"
                "13w5g54a9184cqlbsq80rnxw4jj4s0d8wv75jsq5r2lms8gncsbr"))

(define rust-num-iter-0.1.45
  (crate-source "num-iter" "0.1.45"
                "1gzm7vc5g9qsjjl3bqk9rz1h6raxhygbrcpbfl04swlh0i506a8l"))

(define rust-num-rational-0.4.2
  (crate-source "num-rational" "0.4.2"
                "093qndy02817vpgcqjnj139im3jl7vkq4h68kykdqqh577d18ggq"))

(define rust-num-threads-0.1.7
  (crate-source "num_threads" "0.1.7"
                "1ngajbmhrgyhzrlc4d5ga9ych1vrfcvfsiqz6zv0h2dpr2wrhwsw"))

(define rust-num-traits-0.2.19
  (crate-source "num-traits" "0.2.19"
                "0h984rhdkkqd4ny9cif7y2azl3xdfb7768hb9irhpsch4q3gq787"))

(define rust-number-prefix-0.4.0
  (crate-source "number_prefix" "0.4.0"
                "1wvh13wvlajqxkb1filsfzbrnq0vrmrw298v2j3sy82z1rm282w3"))

(define rust-numtoa-0.2.4
  (crate-source "numtoa" "0.2.4"
                "03yhkhjb3d1zx22m3pgcbpk8baj0zzvaxqc25c584sdq77jw98ka"))

(define rust-oauth2-5.0.0
  (crate-source "oauth2" "5.0.0"
                "0zfn67m93qfh9gyxxx1hj6yprk9dkr3hm1mi4ni23pqlj3kikqji"))

(define rust-objc2-0.6.3
  (crate-source "objc2" "0.6.3"
                "01ccrb558qav2rqrmk0clzqzdd6r1rmicqnf55xqam7cw2f5khmp"))

(define rust-objc2-0.6.4
  (crate-source "objc2" "0.6.4"
                "17x8qpl512frscfqbmgjr20kg3y4r0xdqxphja17dz5f0znsh4is"))

(define rust-objc2-cloud-kit-0.3.2
  (crate-source "objc2-cloud-kit" "0.3.2"
                "0714xrydi9wvh25s2110sjfpx9mv4xs9p4ys71q8fhxvh3c79bbk"))

(define rust-objc2-core-data-0.3.2
  (crate-source "objc2-core-data" "0.3.2"
                "1ylqsa6hpma7k4090pkil8b7c0i8dcxnh46zwhnfidgv7rjjlh0b"))

(define rust-objc2-core-foundation-0.3.2
  (crate-source "objc2-core-foundation" "0.3.2"
                "0dnmg7606n4zifyjw4ff554xvjmi256cs8fpgpdmr91gckc0s61a"))

(define rust-objc2-core-graphics-0.3.2
  (crate-source "objc2-core-graphics" "0.3.2"
                "01x8413pxq0m5rwidlaczni8v5cz9dc3xqzq8l9zlpl9cv8cj8p0"))

(define rust-objc2-core-image-0.3.2
  (crate-source "objc2-core-image" "0.3.2"
                "01phi7cx2k32a8x45qr0y1623l2b8gg764c6isgj15rbinrn7mg5"))

(define rust-objc2-core-location-0.3.2
  (crate-source "objc2-core-location" "0.3.2"
                "02908pp1knq64wjq07zd6q2z77qppdpd7l2z0by77jabw8a74d6a"))

(define rust-objc2-core-text-0.3.2
  (crate-source "objc2-core-text" "0.3.2"
                "0bfrzqxhgh4y1imk1bb9g0v28g0frigls6hnc942npfj93xhvphc"))

(define rust-objc2-encode-4.1.0
  (crate-source "objc2-encode" "4.1.0"
                "0cqckp4cpf68mxyc2zgnazj8klv0z395nsgbafa61cjgsyyan9gg"))

(define rust-objc2-foundation-0.3.2
  (crate-source "objc2-foundation" "0.3.2"
                "0wijkxzzvw2xkzssds3fj8279cbykz2rz9agxf6qh7y2agpsvq73"))

(define rust-objc2-io-kit-0.3.2
  (crate-source "objc2-io-kit" "0.3.2"
                "05dvfcf97w39daaj5qsbfc399lw9hbx3s4h9nwgxrmlpjnizpyik"))

(define rust-objc2-io-surface-0.3.2
  (crate-source "objc2-io-surface" "0.3.2"
                "07fqx4fmwydf2arrc4xs4awv7zyzzxh60fyqdfmrpm9n148qh1qq"))

(define rust-objc2-quartz-core-0.3.2
  (crate-source "objc2-quartz-core" "0.3.2"
                "07vzaf6y1lk7zygkgvpp23mm19ipdm9yq8af22gvywdkaa23bhcn"))

(define rust-objc2-ui-kit-0.3.2
  (crate-source "objc2-ui-kit" "0.3.2"
                "08mbgqg8pffclyxpz2lr8r1fv8wn2i4m1k6bk1s5fvy06f766zfq"))

(define rust-objc2-user-notifications-0.3.2
  (crate-source "objc2-user-notifications" "0.3.2"
                "0gk1frfj875pkbz3ncs8swvjgdipz3vwq5l42vd3rxzypf615ycx"))

(define rust-object-0.32.2
  (crate-source "object" "0.32.2"
                "0hc4cjwyngiy6k51hlzrlsxgv5z25vv7c2cp0ky1lckfic0259m6"))

(define rust-object-0.36.5
  (crate-source "object" "0.36.5"
                "0gk8lhbs229c68lapq6w6qmnm4jkj48hrcw5ilfyswy514nhmpxf"))

(define rust-object-0.36.7
  (crate-source "object" "0.36.7"
                "11vv97djn9nc5n6w1gc6bd96d2qk2c8cg1kw5km9bsi3v4a8x532"))

(define rust-object-0.37.3
  (crate-source "object" "0.37.3"
                "1zikiy9xhk6lfx1dn2gn2pxbnfpmlkn0byd7ib1n720x0cgj0xpz"))

(define rust-oci-client-0.15.0
  (crate-source "oci-client" "0.15.0"
                "0wi1xjshgns7acgy7jj3qn6chx67i713sg9kdlwbq24y649xyx4v"
                #:snippet '(delete-file-recursively "tests")))

(define rust-oci-spec-0.8.4
  (crate-source "oci-spec" "0.8.4"
                "026kw3nj3fbiaf0ca8iwmk1575179dwaqrlzybxmhcnfhcmsaggw"))

(define rust-oid-registry-0.8.1
  (crate-source "oid-registry" "0.8.1"
                "1dxm6qkkkk4dq3ln1v83d80k8bvicm6mspsxrj3n06yy7pzhrx0j"))

(define rust-olpc-cjson-0.1.4
  (crate-source "olpc-cjson" "0.1.4"
                "10vhbzg802jqzkbkw6i3q36g8imxx0rdckq7bmqsg0gynp4q6qb9"))

(define rust-once-cell-1.20.2
  (crate-source "once_cell" "1.20.2"
                "0xb7rw1aqr7pa4z3b00y7786gyf8awx2gca3md73afy76dzgwq8j"))

(define rust-once-cell-1.21.3
  (crate-source "once_cell" "1.21.3"
                "0b9x77lb9f1j6nqgf5aka4s2qj0nly176bpbrv6f9iakk5ff3xa2"))

(define rust-once-cell-1.21.4
  (crate-source "once_cell" "1.21.4"
                "0l1v676wf71kjg2khch4dphwh1jp3291ffiymr2mvy1kxd5kwz4z"))

(define rust-once-cell-polyfill-1.70.1
  (crate-source "once_cell_polyfill" "1.70.1"
                "1bg0w99srq8h4mkl68l1mza2n2f2hvrg0n8vfa3izjr5nism32d4"))

(define rust-once-cell-polyfill-1.70.2
  (crate-source "once_cell_polyfill" "1.70.2"
                "1zmla628f0sk3fhjdjqzgxhalr2xrfna958s632z65bjsfv8ljrq"))

(define rust-onig-6.5.1
  (crate-source "onig" "6.5.1"
                "1w63vbzamn2v9jpnlj3wkglapqss0fcvhhd8pqafzkis8iirqsrk"))

(define rust-onig-sys-69.9.1
  (crate-source "onig_sys" "69.9.1"
                "1p17cxzqnpqzpzamh7aqwpagxlnbhzs6myxw4dgz2v9xxxp6ry67"
                #:snippet '(delete-file-recursively "oniguruma")))

(define rust-oorandom-11.1.4
  (crate-source "oorandom" "11.1.4"
                "1sg4j19r5302a6jpn0kgfkbjnslrqr3ynxv8x2h2ddaaw7kvn45l"))

(define rust-oorandom-11.1.5
  (crate-source "oorandom" "11.1.5"
                "07mlf13z453fq01qff38big1lh83j8l6aaglf63ksqzzqxc0yyfn"))

(define rust-opaque-debug-0.3.1
  (crate-source "opaque-debug" "0.3.1"
                "10b3w0kydz5jf1ydyli5nv10gdfp97xh79bgz327d273bs46b3f0"))

(define rust-open-5.3.2
  (crate-source "open" "5.3.2"
                "15ggfx1p8rl7w4rr1n5qj1wxy1kk7757lsjpyc947a9fwri3aj72"))

(define rust-open-5.3.3
  (crate-source "open" "5.3.3"
                "1g1403a17xfa136h6jshxkaa0yq2fh8sb404jycb369pzakp7fs3"))

(define rust-opendal-0.54.1
  (crate-source "opendal" "0.54.1"
                "0m0p0987rfw242mp436ihmm13zxcrb0jq4rd80a0kx9cz9cdmbs2"))

(define rust-openidconnect-4.0.1
  (crate-source "openidconnect" "4.0.1"
                "1cpjgrsm2j3f37ag59ny7l8if1f1yfny3g16xnxn99rfp84ng30d"))

(define rust-openssl-0.10.66
  (crate-source "openssl" "0.10.66"
                "1hfr9ffx67j455aqrmyys3c8l65ngbqrl5qi3v3fi8vhddwg8acm"
                #:snippet '(delete-file-recursively "test")))

(define rust-openssl-0.10.75
  (crate-source "openssl" "0.10.75"
                "0a238gvrzjq0r62a7472i685hi5jjzgfj72kp1xd32ir46qqv0q8"
                #:snippet '(delete-file-recursively "test")))

(define rust-openssl-0.10.76
  (crate-source "openssl" "0.10.76"
                "1kwfn77qi342fr3hn1kxza6hslyma4ylszlcbg3a4vp1fln0074m"
                #:snippet '(delete-file-recursively "test")))

(define rust-openssl-macros-0.1.1
  (crate-source "openssl-macros" "0.1.1"
                "173xxvfc63rr5ybwqwylsir0vq6xsj4kxiv4hmg4c3vscdmncj59"))

(define rust-openssl-probe-0.1.5
  (crate-source "openssl-probe" "0.1.5"
                "1kq18qm48rvkwgcggfkqq6pm948190czqc94d6bm2sir5hq1l0gz"))

(define rust-openssl-probe-0.1.6
  (crate-source "openssl-probe" "0.1.6"
                "0bl52x55laalqb707k009h8kfawliwp992rlsvkzy49n47p2fpnh"))

(define rust-openssl-probe-0.2.1
  (crate-source "openssl-probe" "0.2.1"
                "1gpwpb7smfhkscwvbri8xzbab39wcnby1jgz1s49vf1aqgsdx1vw"))

(define rust-openssl-src-300.5.5+3.5.5 #f)

(define rust-openssl-sys-0.9.103
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "openssl-sys" "0.9.103"
                "1mi9r5vbgqqwfa2nqlh2m0r1v5abhzjigfbi7ja0mx0xx7p8v7kz"))

(define rust-openssl-sys-0.9.111
  (crate-source "openssl-sys" "0.9.111"
                "08f3mpsabivfi3fd0qv9231qidqy68lr8a4qi32y6xda43av5jl2"
                #:snippet
                #~(begin
                    ;; Remove dependency on boringssl and vendor openssl source.
                    (substitute* "Cargo.toml.orig"
                      (("vendored = .*") "vendored = []\n")
                      ((".*bssl.*") "")
                      ((".*openssl-src.*") "")
                      ;; Allow any version of bindgen.
                      (("(bindgen = \\{ version =) \".*\"," all bindgen)
                       (string-append bindgen "\"*\",")))
                    (copy-file "Cargo.toml.orig" "Cargo.toml"))))

(define rust-openssl-sys-0.9.112
  (crate-source "openssl-sys" "0.9.112"
                "1nyvn3nvkcknjpkh8c19zjb9q3mbcyxgsvajw4mm09p2ngrmmmap"
                #:snippet
                #~(begin
                    ;; Remove dependency on boringssl and vendor openssl source.
                    (substitute* "Cargo.toml.orig"
                      (("vendored = .*") "vendored = []\n")
                      ((".*bssl.*") "")
                      ((".*openssl-src.*") "")
                      ;; Allow any version of bindgen.
                      (("(bindgen = \\{ version =) \".*\"," _ bindgen)
                       (string-append bindgen "\"*\",")))
                    (copy-file "Cargo.toml.orig" "Cargo.toml"))))

(define rust-opentelemetry-0.20.0
  (crate-source "opentelemetry" "0.20.0"
                "0m2cg0kqv8hplm3w6aajjm4yl05k19a5k9bidzmjyv8fphvxk4cm"))

(define rust-opentelemetry-0.21.0
  (crate-source "opentelemetry" "0.21.0"
                "12jfmyx8k9q2sjlx4wp76ddzaf94i7lnkliv1c9mj164bnd36chy"))

(define rust-opentelemetry-0.22.0
  (crate-source "opentelemetry" "0.22.0"
                "1gv70rx8172g9n82v9f97ircax7v4ydzyprq1nvsxwp3gfc5f3ch"))

(define rust-opentelemetry-0.23.0
  (crate-source "opentelemetry" "0.23.0"
                "0xia0flm8w561in05qd5axhaf7qgcfnrfibjdzh17rwk90fsjs8v"))

(define rust-opentelemetry-0.24.0
  (crate-source "opentelemetry" "0.24.0"
                "15msgya5nandw9chxdr76k7sj9kg6gqj9dyfzrz5pxf4xrimldjc"))

(define rust-opentelemetry-0.25.0
  (crate-source "opentelemetry" "0.25.0"
                "1bwnw4i9wv3a2dhb4n5pkhbkvpq3x9sgjlqshlkd075psg9h2f40"))

(define rust-opentelemetry-0.26.0
  (crate-source "opentelemetry" "0.26.0"
                "05yd0ms1wqn28x8b1hshyr59lfmzsddnx5l080c5h6lxk767802p"))

(define rust-opentelemetry-0.27.1
  (crate-source "opentelemetry" "0.27.1"
                "1mx6kc1479pkak49xxy98jzqnfilkm1bc56liryvjdzd52606w5b"))

(define rust-opentelemetry-0.28.0
  (crate-source "opentelemetry" "0.28.0"
                "09k43sgaarw3zx5j434ngq1canpcjibsbxaqqa8dyp0acxxncvi3"))

(define rust-opentelemetry-0.29.1
  (crate-source "opentelemetry" "0.29.1"
                "0v6ijlxs486yip2zbjdpgqc525q8l8k9s8ddz6b4ixvm4xz271wy"))

(define rust-opentelemetry-0.30.0
  (crate-source "opentelemetry" "0.30.0"
                "1rjjwlvhr7h01kl0768v9i7ng77l1axxfzbg29ancxbjrgj1dx5a"))

(define rust-opentelemetry-api-0.20.0
  (crate-source "opentelemetry_api" "0.20.0"
                "16sv4rdm417v3d3mkk9vgksx7fvlk2qqpnm3dhhb3c9x68jzg0ca"))

(define rust-opentelemetry-sdk-0.20.0
  (crate-source "opentelemetry_sdk" "0.20.0"
                "09l0vl76yv61pp93vr2kf4khc3x9sjhapjwzg4wq3m0j0rd713ps"))

(define rust-opentelemetry-sdk-0.21.2
  (crate-source "opentelemetry_sdk" "0.21.2"
                "1r7gw2j2n800rd0vdnga32yhlfmc3c4y0sadcr97licam74aw5ig"))

(define rust-opentelemetry-sdk-0.22.1
  (crate-source "opentelemetry_sdk" "0.22.1"
                "0zkbkl29qik7cfmwbhr2ncink8fp9vi5x2qgk8gf6jg67c8wg44y"))

(define rust-opentelemetry-sdk-0.23.0
  (crate-source "opentelemetry_sdk" "0.23.0"
                "1zflfbjvp7hrfkny550py6rk0lngfph8dz97wv9842m9x9c2scdf"))

(define rust-opentelemetry-sdk-0.24.1
  (crate-source "opentelemetry_sdk" "0.24.1"
                "1pr8phigsfki77wh79g6vz6flnhgnr09pm18g2hj83y81r4sqbk9"))

(define rust-opentelemetry-sdk-0.25.0
  (crate-source "opentelemetry_sdk" "0.25.0"
                "10lcaid3d1rzmbx1hf448vh47yaww8h0asp3r7lwdnx38xmhvnp0"))

(define rust-opentelemetry-sdk-0.26.0
  (crate-source "opentelemetry_sdk" "0.26.0"
                "1wv2r34p5pxbyd1pp19ary5wp3q2svxlpvi93brc3kf9ykcjginj"))

(define rust-opentelemetry-sdk-0.27.1
  (crate-source "opentelemetry_sdk" "0.27.1"
                "1f1sw5xjgbdz0nxfhkj7qwmjahffhmbk6lnzdmab5c7rxrn9s7i3"))

(define rust-opentelemetry-sdk-0.28.0
  (crate-source "opentelemetry_sdk" "0.28.0"
                "0w4mycm070f4knvi1x5v199apd1fvi0712qiyv0pz70889havpw4"))

(define rust-opentelemetry-sdk-0.29.0
  (crate-source "opentelemetry_sdk" "0.29.0"
                "02r99lz30zrb8870vivww8cvwhdi78v5fv5sq6mr8wyls4hzppmg"))

(define rust-opentelemetry-sdk-0.30.0
  (crate-source "opentelemetry_sdk" "0.30.0"
                "0jvsqhdrka9ppyfr3y6rhj4ai61wgrfk0970jqcd2cayksm49xhi"))

(define rust-opentelemetry-stdout-0.1.0
  (crate-source "opentelemetry-stdout" "0.1.0"
                "1imhbnh2lffjrz5s4vbpwaryb7bqc99cgrdzvkvd7yf03cr51mcb"))

(define rust-opentelemetry-stdout-0.2.0
  (crate-source "opentelemetry-stdout" "0.2.0"
                "0gpnf02d7aidj7008w0sggxchh53bdr0ca68k84pdharrps2sfy1"))

(define rust-opentelemetry-stdout-0.3.0
  (crate-source "opentelemetry-stdout" "0.3.0"
                "0y4gcihvgdjj8xaw2833r4gk5pc3865b7h5ga38zqfpjh6rjipsb"))

(define rust-opentelemetry-stdout-0.4.0
  (crate-source "opentelemetry-stdout" "0.4.0"
                "1zhv95xkxdgirmazah4bl5nbfc1cyw687rmjzqwbf0mg0szq1l6n"))

(define rust-opentelemetry-stdout-0.5.0
  (crate-source "opentelemetry-stdout" "0.5.0"
                "11r2b1w3s7wwv5yrr44i61plglzhfpy3nv64fyd15rlbbcsd826l"))

(define rust-option-ext-0.2.0
  (crate-source "option-ext" "0.2.0"
                "0zbf7cx8ib99frnlanpyikm1bx8qn8x602sw1n7bg6p9x94lyx04"))

(define rust-ordered-float-2.10.1
  (crate-source "ordered-float" "2.10.1"
                "075i108hr95pr7hy4fgxivib5pky3b6b22rywya5qyd2wmkrvwb8"))

(define rust-ordered-float-3.9.2
  (crate-source "ordered-float" "3.9.2"
                "1p3jkxlz89ndm4lmwr2n5kdnckhm5pcmqqkihkag259dff8c7qgi"))

(define rust-ordered-float-4.6.0
  (crate-source "ordered-float" "4.6.0"
                "0ldrcgilsiijd141vw51fbkziqmh5fpllil3ydhirjm67wdixdvv"))

(define rust-ordered-float-5.1.0
  (crate-source "ordered-float" "5.1.0"
                "0b8gs4syw1bb008ds3h6qb0sggbg5hchhvbqqd028mhsj337jivz"))

(define rust-ordered-multimap-0.7.3
  (crate-source "ordered-multimap" "0.7.3"
                "0ygg08g2h381r3zbclba4zx4amm25zd2hsqqmlxljc00mvf3q829"))

(define rust-ordered-stream-0.2.0
  (crate-source "ordered-stream" "0.2.0"
                "0l0xxp697q7wiix1gnfn66xsss7fdhfivl2k7bvpjs4i3lgb18ls"))

(define rust-ordermap-1.1.0
  (crate-source "ordermap" "1.1.0"
                "05b7rlp6dcdyfaq5sman2kf03chfgr7rc6ibq8l3dg8v0y98r9yg"))

(define rust-os-info-3.13.0
  (crate-source "os_info" "3.13.0"
                "14l34rda46f6wg9xyy914f6whv561561dfjsdn269m82hj8vafbw"))

(define rust-os-pipe-1.2.3
  (crate-source "os_pipe" "1.2.3"
                "0rqrvm7fdp790b4ks3kcdzsgkz2528xrn3vxc9l4nf1inj2ax3vx"))

(define rust-os-release-0.1.0
  (crate-source "os-release" "0.1.0"
                "09zckcazggm33cbhjgdajm8rg41x9y75yf13rhcyqlqvyzi9mwl2"))

(define rust-os-str-bytes-6.6.1
  (crate-source "os_str_bytes" "6.6.1"
                "1885z1x4sm86v5p41ggrl49m58rbzzhd1kj72x46yy53p62msdg2"))

(define rust-outref-0.5.2
  (crate-source "outref" "0.5.2"
                "03pzw9aj4qskqhh0fkagy2mkgfwgj5a1m67ajlba5hw80h68100s"))

(define rust-overload-0.1.1
  (crate-source "overload" "0.1.1"
                "0fdgbaqwknillagy1xq7xfgv60qdbk010diwl7s1p0qx7hb16n5i"
                #:snippet '(delete-file "logo.png")))

(define rust-owo-colors-4.2.3
  (crate-source "owo-colors" "4.2.3"
                "0ljavh4hfxmlyjr67hyii5875p55kjg24crkj6h937m7kxr02scw"))

(define rust-p256-0.11.1
  (crate-source "p256" "0.11.1"
                "151mqd8m25c8ib97saz4fwkg4nhw098i051gazg2l7pm13flxx2i"
                #:snippet '(for-each delete-file-recursively '("src/test_vectors" "tests"))))

(define rust-p256-0.13.2
  (crate-source "p256" "0.13.2"
                "0jyd3c3k239ybs59ixpnl7dqkmm072fr1js8kh7ldx58bzc3m1n9"
                #:snippet '(for-each delete-file-recursively '("src/test_vectors" "tests"))))

(define rust-p384-0.13.1
  (crate-source "p384" "0.13.1"
                "1dnnp133mbpp72mfss3fhm8wx3yp3p3abdhlix27v92j19kz2hpy"
                #:snippet '(delete-file-recursively "src/test_vectors")))

(define rust-p521-0.13.3
  (crate-source "p521" "0.13.3"
                "1cl5y2aypa1vxg181a0na3abndz1981pfdp2zkyml88z3wbf5j8g"
                #:snippet '(delete-file-recursively "src/test_vectors")))

(define rust-packet-builder-0.7.0.bf5a89b
  (origin
    (method git-fetch)
    (uri
     (git-reference
       (url "https://github.com/cyqsimon/packet_builder.git")
       (commit "bf5a89ba75795f5067bb03fa8de00b833ffe4eae")))
    (file-name (git-file-name "rust-packet-builder" "0.7.0.bf5a89b"))
    (sha256 (base32 "0g56mxvczm44l8x1fdfqnlimglzn8lr0jsadvi4p5kvznsf6n4rb"))))

(define rust-page-size-0.6.0
  (crate-source "page_size" "0.6.0"
                "1nj0rrwpvagagssljbm29ww1iyrrg15p1q4sk70r2cfi9qcv5m9h"))

(define rust-pageant-0.2.0
  (crate-source "pageant" "0.2.0"
                "15amzzj329idv7sz0p9vf4av10ym1717x39nvd4cz3bdbybpylqv"))

(define rust-palette-0.7.6
  (crate-source "palette" "0.7.6"
                "1rmn02mv6cb112504qyg7pyfa83c08hxpk5sw7jc5v659hc73gsc"))

(define rust-palette-derive-0.7.6
  (crate-source "palette_derive" "0.7.6"
                "0c0xhpk1nqyq4jr2m8xnka7w47vqzc7m2vq9ih8wxyjv02phs0zm"))

(define rust-papergrid-0.17.0
  (crate-source "papergrid" "0.17.0"
                "1wg3k8kgv0rgxqszf5c6dv6347mm58qb5kii0q4g9n2iif614y39"))

(define rust-parking-2.2.1
  (crate-source "parking" "2.2.1"
                "1fnfgmzkfpjd69v4j9x737b1k8pnn054bvzcn5dm3pkgq595d3gk"))

(define rust-parking-lot-0.11.2
  (crate-source "parking_lot" "0.11.2"
                "16gzf41bxmm10x82bla8d6wfppy9ym3fxsmdjyvn61m66s0bf5vx"))

(define rust-parking-lot-0.12.3
  (crate-source "parking_lot" "0.12.3"
                "09ws9g6245iiq8z975h8ycf818a66q3c6zv4b5h8skpm7hc1igzi"))

(define rust-parking-lot-0.12.4
  (crate-source "parking_lot" "0.12.4"
                "04sab1c7304jg8k0d5b2pxbj1fvgzcf69l3n2mfpkdb96vs8pmbh"))

(define rust-parking-lot-0.12.5
  (crate-source "parking_lot" "0.12.5"
                "06jsqh9aqmc94j2rlm8gpccilqm6bskbd67zf6ypfc0f4m9p91ck"))

(define rust-parking-lot-core-0.8.6
  (crate-source "parking_lot_core" "0.8.6"
                "1p2nfcbr0b9lm9rglgm28k6mwyjwgm4knipsmqbgqaxdy3kcz8k0"))

(define rust-parking-lot-core-0.9.10
  (crate-source "parking_lot_core" "0.9.10"
                "1y3cf9ld9ijf7i4igwzffcn0xl16dxyn4c5bwgjck1dkgabiyh0y"))

(define rust-parking-lot-core-0.9.11
  (crate-source "parking_lot_core" "0.9.11"
                "19g4d6m5k4ggacinqprnn8xvdaszc3y5smsmbz1adcdmaqm8v0xw"))

(define rust-parking-lot-core-0.9.12
  (crate-source "parking_lot_core" "0.9.12"
                "1hb4rggy70fwa1w9nb0svbyflzdc69h047482v2z3sx2hmcnh896"))

(define rust-parse-zoneinfo-0.3.1
  (crate-source "parse-zoneinfo" "0.3.1"
                "093cs8slbd6kyfi6h12isz0mnaayf5ha8szri1xrbqj4inqhaahz"))

(define rust-partial-ref-0.3.3
  (crate-source "partial_ref" "0.3.3"
                "034i78nmzp2bdapvpz8fgh14932aj0s70l5s1kj5d5j7n74qnwhg"))

(define rust-partial-ref-derive-0.3.3
  (crate-source "partial_ref_derive" "0.3.3"
                "10bm0pxwjph40z9pqwdzkkkbyz9n1h6lx69f6jjvb65qnln1s3ih"))

(define rust-password-hash-0.5.0
  (crate-source "password-hash" "0.5.0"
                "0ri1mim11zk0a9s40zdi288dfqvmdiryc7lw8vl46b59ifa08vrl"))

(define rust-paste-1.0.15
  (crate-source "paste" "1.0.15"
                "02pxffpdqkapy292harq6asfjvadgp1s005fip9ljfsn9fvxgh2p"))

(define rust-pastey-0.1.1
  (crate-source "pastey" "0.1.1"
                "1v389jkifv757903flrrps67dvc6q6giwlyx3xi33hcfjmgjxyrm"))

(define rust-path-absolutize-3.1.1
  (crate-source "path-absolutize" "3.1.1"
                "1xc36c5lz187wy452qph3lrr41x8ffgxk1clj2s9b8czwwgkibz4"))

(define rust-path-dedot-3.1.1
  (crate-source "path-dedot" "3.1.1"
                "15wkx8q3vra34fslzlg1lkq7liyxwqrpbxiz44a28wa7w3bhmfh7"))

(define rust-path-resolver-0.2.5
  (crate-source "path_resolver" "0.2.5"
                "1nyrsfcavrz3yd0y0yyka3wrzg0impm3xzqf4z440wpw4ypxk96n"))

(define rust-path-slash-0.2.1
  (crate-source "path-slash" "0.2.1"
                "0hjgljv4vy97qqw9gxnwzqhhpysjss2yhdphfccy3c388afhk48y"))

(define rust-pathdiff-0.2.3
  (crate-source "pathdiff" "0.2.3"
                "1lrqp4ip05df8dzldq6gb2c1sq2gs54gly8lcnv3rhav1qhwx56z"))

(define rust-pbkdf2-0.12.2
  (crate-source "pbkdf2" "0.12.2"
                "1wms79jh4flpy1zi8xdp4h8ccxv4d85adc6zjagknvppc5vnmvgq"))

(define rust-pem-3.0.6
  (crate-source "pem" "3.0.6"
                "1glia9vv51wx79cysqxgdha6g1bwbbr20bfhijlk2nxw4qycac0x"))

(define rust-pem-rfc7468-0.7.0
  (crate-source "pem-rfc7468" "0.7.0"
                "04l4852scl4zdva31c1z6jafbak0ni5pi0j38ml108zwzjdrrcw8"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pem-rfc7468-1.0.0
  (crate-source "pem-rfc7468" "1.0.0"
                "1nck8ig71axy21lsick2f9vcw7329mlx2hs88d382wz7w0im8c56"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pep440-rs-0.7.3
  (crate-source "pep440_rs" "0.7.3"
                "177vv3fvdsp80x9hi2wigw3hkg7pxq6v4hjzfhrdxqwnyfhmq29i"))

(define rust-pep508-rs-0.9.2
  (crate-source "pep508_rs" "0.9.2"
                "01fcbf9vq8ya3shlsmx04fyz5n7h4vm8ixrgrnnzq8a10qkp5vps"))

(define rust-percent-encoding-2.3.1
  (crate-source "percent-encoding" "2.3.1"
                "0gi8wgx0dcy8rnv1kywdv98lwcx67hz0a0zwpib5v2i08r88y573"))

(define rust-percent-encoding-2.3.2
  (crate-source "percent-encoding" "2.3.2"
                "083jv1ai930azvawz2khv7w73xh8mnylk7i578cifndjn5y64kwv"))

(define rust-pest-2.8.1
  (crate-source "pest" "2.8.1"
                "08s342r6vv6ml5in4jk7pb97wgpf0frcnrvg0sqshn23sdb5zc0x"))

(define rust-pest-2.8.4
  (crate-source "pest" "2.8.4"
                "08ky7sxla38qbzq8m3nf0ppxlayk99w3amzhg40s9ssfdl5d5kyb"))

(define rust-pest-2.8.5
  (crate-source "pest" "2.8.5"
                "1xvm5gz0b2r629rilfpnn9fl5riii8sqs5ak9dqflr5445fb17ic"))

(define rust-pest-2.8.6
  (crate-source "pest" "2.8.6"
                "0qm6kpqsbn2p6vkd7v4j3g7wsjby2ip6di1h6kx7vlq921h8r170"))

(define rust-pest-derive-2.8.1
  (crate-source "pest_derive" "2.8.1"
                "1g20ma4y29axbjhi3z64ihhpqzmiix71qjn7bs224yd7isg6s1dv"))

(define rust-pest-derive-2.8.4
  (crate-source "pest_derive" "2.8.4"
                "0zsdv4ipr8fsk24m1irrb0mkyilzpqhw4vn2mnk1qyz6mn0jkxsi"))

(define rust-pest-derive-2.8.5
  (crate-source "pest_derive" "2.8.5"
                "1v9ln8pklrinkd8vhlrm29bpwb0s9dv7416qg7x43i19sg7dpyb8"))

(define rust-pest-derive-2.8.6
  (crate-source "pest_derive" "2.8.6"
                "0xzysvcyfs0pkn2801rg811y83jx2rvpqnjxs47c3ri1xbqqdx0i"))

(define rust-pest-generator-2.8.1
  (crate-source "pest_generator" "2.8.1"
                "0rj9a20g4bjb4sl3zyzpxqg8mbn8c1kxp0nw08rfp0gp73k09r47"))

(define rust-pest-generator-2.8.4
  (crate-source "pest_generator" "2.8.4"
                "098n4wyqi0wg2x8ffbjjdpnl2z7c3bw7d2q8h2d723dmrpcfzsfy"))

(define rust-pest-generator-2.8.5
  (crate-source "pest_generator" "2.8.5"
                "1rcfp9inzxm7alkfvj9zjazhxnqah672swcg7ks493x7a586vf9v"))

(define rust-pest-generator-2.8.6
  (crate-source "pest_generator" "2.8.6"
                "0kzrcik2ww0qh84jlv8xqc0zmzgl3xy41vf1cfli1chkgdjc8h40"))

(define rust-pest-meta-2.8.1
  (crate-source "pest_meta" "2.8.1"
                "1mf01iln7shbnyxpdfnpf59gzn83nndqjkwiw3yh6n8g2wgi1lgd"))

(define rust-pest-meta-2.8.4
  (crate-source "pest_meta" "2.8.4"
                "10jvy17rin1xwh3nb2a3irfdi4z7khisdbrfllxw3gbn1s4707dz"))

(define rust-pest-meta-2.8.5
  (crate-source "pest_meta" "2.8.5"
                "0r93xxn1hvgbhfnlj3ibpllsp14z1gcwz46lrxq1fqp8nnsi68b0"))

(define rust-pest-meta-2.8.6
  (crate-source "pest_meta" "2.8.6"
                "08126skq2lxysinp6v917niszhnnh6d6a9kg2i0a28b0sdlmr0c9"))

(define rust-petgraph-0.8.3
  (crate-source "petgraph" "0.8.3"
                "0mblnaqbx1y20h5y7pz6y11hk9jjk6k87lsmn7jxaq3hm67ba0c7"
                #:snippet '(delete-file-recursively "assets")))

(define rust-phf-0.11.3
  (crate-source "phf" "0.11.3"
                "0y6hxp1d48rx2434wgi5g8j1pr8s5jja29ha2b65435fh057imhz"))

(define rust-phf-codegen-0.11.3
  (crate-source "phf_codegen" "0.11.3"
                "0si1n6zr93kzjs3wah04ikw8z6npsr39jw4dam8yi9czg2609y5f"))

(define rust-phf-codegen-0.7.24
  (crate-source "phf_codegen" "0.7.24"
                "0zjiblicfm0nrmr2xxrs6pnf6zz2394wgch6dcbd8jijkq98agmh"))

(define rust-phf-generator-0.11.3
  (crate-source "phf_generator" "0.11.3"
                "0gc4np7s91ynrgw73s2i7iakhb4lzdv1gcyx7yhlc0n214a2701w"))

(define rust-phf-generator-0.7.24
  (crate-source "phf_generator" "0.7.24"
                "0qi62gxk3x3whrmw5c4i71406icqk11qmpgln438p6qm7k4lqdh9"))

(define rust-phf-macros-0.11.3
  (crate-source "phf_macros" "0.11.3"
                "05kjfbyb439344rhmlzzw0f9bwk9fp95mmw56zs7yfn1552c0jpq"))

(define rust-phf-shared-0.11.3
  (crate-source "phf_shared" "0.11.3"
                "1rallyvh28jqd9i916gk5gk2igdmzlgvv5q0l3xbf3m6y8pbrsk7"))

(define rust-phf-shared-0.7.24
  (crate-source "phf_shared" "0.7.24"
                "18371fla0vsj7d6d5rlfb747xbr2in11ar9vgv5qna72bnhp2kr3"))

(define rust-pico-args-0.5.0
  (crate-source "pico-args" "0.5.0"
                "05d30pvxd6zlnkg2i3ilr5a70v3f3z2in18m67z25vinmykngqav"))

(define rust-pin-project-1.1.10
  (crate-source "pin-project" "1.1.10"
                "12kadbnfm1f43cyadw9gsbyln1cy7vj764wz5c8wxaiza3filzv7"))

(define rust-pin-project-internal-1.1.10
  (crate-source "pin-project-internal" "1.1.10"
                "0qgqzfl0f4lzaz7yl5llhbg97g68r15kljzihaw9wm64z17qx4bf"))

(define rust-pin-project-lite-0.2.14
  (crate-source "pin-project-lite" "0.2.14"
                "00nx3f04agwjlsmd3mc5rx5haibj2v8q9b52b0kwn63wcv4nz9mx"))

(define rust-pin-project-lite-0.2.16
  (crate-source "pin-project-lite" "0.2.16"
                "16wzc7z7dfkf9bmjin22f5282783f6mdksnr0nv0j5ym5f9gyg1v"))

(define rust-pin-project-lite-0.2.17
  (crate-source "pin-project-lite" "0.2.17"
                "1kfmwvs271si96zay4mm8887v5khw0c27jc9srw1a75ykvgj54x8"))

(define rust-pin-utils-0.1.0
  (crate-source "pin-utils" "0.1.0"
                "117ir7vslsl2z1a7qzhws4pd01cg2d3338c47swjyvqv2n60v1wb"))

(define rust-piper-0.2.4
  (crate-source "piper" "0.2.4"
                "0rn0mjjm0cwagdkay77wgmz3sqf8fqmv9d9czm79mvr2yj8c9j4n"))

(define rust-piper-0.2.5
  (crate-source "piper" "0.2.5"
                "1hd3j94mw5dwc457gs9ssb2r5b9iipywndf5srqx7pj38jd4fdf8"))

(define rust-pkcs1-0.7.5
  (crate-source "pkcs1" "0.7.5"
                "0zz4mil3nchnxljdfs2k5ab1cjqn7kq5lqp62n9qfix01zqvkzy8"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkcs1-0.8.0-rc.4
  (crate-source "pkcs1" "0.8.0-rc.4"
                "13h813hfymmlrvrvqy7azas525sf37chy5lg0km9dbvr4yajwvcq"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkcs5-0.7.1
  (crate-source "pkcs5" "0.7.1"
                "19k9igzay529fqj90qdkgnvmvwp65wzw73h2vn3sigqq3b4y4iz8"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkcs8-0.10.2
  (crate-source "pkcs8" "0.10.2"
                "1dx7w21gvn07azszgqd3ryjhyphsrjrmq5mmz1fbxkj5g0vv4l7r"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkcs8-0.11.0-rc.11
  (crate-source "pkcs8" "0.11.0-rc.11"
                "0xs5r1l3zfm3l4js1prqmxj2i8mawdhm2yrdn10vfvn0jri2p4hj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkcs8-0.9.0
  (crate-source "pkcs8" "0.9.0"
                "1fm4sigvcd0zpzg9jcp862a8p272kk08b9lgcs1dm1az19cjrjly"
                #:snippet '(delete-file-recursively "tests")))

(define rust-pkg-config-0.3.31
  (crate-source "pkg-config" "0.3.31"
                "1wk6yp2phl91795ia0lwkr3wl4a9xkrympvhqq8cxk4d75hwhglm"))

(define rust-pkg-config-0.3.32
  (crate-source "pkg-config" "0.3.32"
                "0k4h3gnzs94sjb2ix6jyksacs52cf1fanpwsmlhjnwrdnp8dppby"))

(define rust-plain-0.2.3
  (crate-source "plain" "0.2.3"
                "19n1xbxb4wa7w891268bzf6cbwq4qvdb86bik1z129qb0xnnnndl"))

(define rust-platforms-3.7.0
  (crate-source "platforms" "3.7.0"
                "0is4y815ypaw2hq3kyjfzl8rvjkwp7l0qzj6afd88715a8cdw8bg"))

(define rust-plist-1.8.0
  (crate-source "plist" "1.8.0"
                "01qyv51ljbvhjbg8mva5c802b3dzrr95y6nd23wjh52xbjhvw3kl"))

(define rust-plotters-0.3.7
  (crate-source "plotters" "0.3.7"
                "0ixpy9svpmr2rkzkxvvdpysjjky4gw104d73n7pi2jbs7m06zsss"))

(define rust-plotters-backend-0.3.7
  (crate-source "plotters-backend" "0.3.7"
                "0ahpliim4hrrf7d4ispc2hwr7rzkn6d6nf7lyyrid2lm28yf2hnz"))

(define rust-plotters-svg-0.3.7
  (crate-source "plotters-svg" "0.3.7"
                "0w56sxaa2crpasa1zj0bhxzihlapqfkncggavyngg0w86anf5fji"))

(define rust-pnet-0.34.0
  (crate-source "pnet" "0.34.0"
                "0r3a41m9xv1n1a9ipdbsh5g97ri7j3j729pyjrbxr8pdirrmn30k"))

(define rust-pnet-base-0.34.0
  (crate-source "pnet_base" "0.34.0"
                "0k2z3jh6vw99bwl0ckpsd142n4yiscza1bmj3b86i2xk7bxzck7y"))

(define rust-pnet-datalink-0.34.0
  (crate-source "pnet_datalink" "0.34.0"
                "1zlq1z3y6flpqh0x2yqczxvzavwpr3mlazbzjv9vnzh6y2mm8n5d"))

(define rust-pnet-macros-0.34.0
  (crate-source "pnet_macros" "0.34.0"
                "010qhwkw597pzmiqmphnf8fl11pwlp5sa2nai90a017fkr4ig2v8"))

(define rust-pnet-macros-support-0.34.0
  (crate-source "pnet_macros_support" "0.34.0"
                "0mhg0dzdxg6lkpx3z60c6nc39dkq9jz1n8hgmf77zlsb5yvjbagf"))

(define rust-pnet-packet-0.34.0
  (crate-source "pnet_packet" "0.34.0"
                "1flhxbwgw9348c955hc0mi6h7ma2qgdqiqm871xgxdwnaf10b859"))

(define rust-pnet-sys-0.34.0
  (crate-source "pnet_sys" "0.34.0"
                "004d28vbaxv3m55cd741mpjm34031c3p2dpp8kazcwxms7n0nz21"))

(define rust-pnet-transport-0.34.0
  (crate-source "pnet_transport" "0.34.0"
                "1hrccv8q29772n3lhcgbwra3wkvhr35zqfirfhpywx79gm6y2dr6"))

(define rust-png-0.17.16
  (crate-source "png" "0.17.16"
                "09kmkms9fmkbkarw0lnf0scqvjwwg3r7riddag0i3q39r0pil5c2"))

(define rust-png-0.18.0
  (crate-source "png" "0.18.0"
                "187jf0m873qn5biix8z7gjdsyf8r6vj3yr495pa0jja6i39wxflp"))

(define rust-png-0.18.1
  (crate-source "png" "0.18.1"
                "0qca282xp8a6d7mikxrwji3f52mjn4vnqxz2v9iz5adj665rnxk0"))

(define rust-polling-2.8.0
  (crate-source "polling" "2.8.0"
                "1kixxfq1af1k7gkmmk9yv4j2krpp4fji2r8j4cz6p6d7ihz34bab"))

(define rust-polling-3.11.0
  (crate-source "polling" "3.11.0"
                "0622qfbxi3gb0ly2c99n3xawp878fkrd1sl83hjdhisx11cly3jx"))

(define rust-poloto-19.1.2
  (crate-source "poloto" "19.1.2"
                "15kbwkairzh24kxlk19zi9a5llcbx71fjlj4lcpyjclq3iabsk8n"))

(define rust-poly1305-0.8.0
  (crate-source "poly1305" "0.8.0"
                "1grs77skh7d8vi61ji44i8gpzs3r9x7vay50i6cg8baxfa8bsnc1"
                #:snippet '(delete-file-recursively "src/fuzz")))

(define rust-polyval-0.6.2
  (crate-source "polyval" "0.6.2"
                "09gs56vm36ls6pyxgh06gw2875z2x77r8b2km8q28fql0q6yc7wx"))

(define rust-portable-atomic-1.11.1
  (crate-source "portable-atomic" "1.11.1"
                "10s4cx9y3jvw0idip09ar52s2kymq8rq9a668f793shn1ar6fhpq"))

(define rust-portable-atomic-1.12.0
  (crate-source "portable-atomic" "1.12.0"
                "1p9rrnq6fdk8byqf1q7x5jbzqwx9yaj99zg8qabmgrgimv2717pm"))

(define rust-portable-atomic-1.13.0
  (crate-source "portable-atomic" "1.13.0"
                "0l79rf3pzlxmmrylr1c4k61qn8hzs6hzz69yk738pdcvsvj7d5zq"))

(define rust-portable-atomic-1.13.1
  (crate-source "portable-atomic" "1.13.1"
                "0j8vlar3n5acyigq8q6f4wjx3k3s5yz0rlpqrv76j73gi5qr8fn3"))

(define rust-portable-atomic-util-0.2.4
  (crate-source "portable-atomic-util" "0.2.4"
                "01rmx1li07ixsx3sqg2bxqrkzk7b5n8pibwwf2589ms0s3cg18nq"))

(define rust-portable-atomic-util-0.2.5
  (crate-source "portable-atomic-util" "0.2.5"
                "1xcm0ia8756k6hdgafx4g3lx3fw0hvz2zqswq7c2sy58gxnvk7bs"))

(define rust-portable-pty-0.9.0
  (crate-source "portable-pty" "0.9.0"
                "07k710gj2ixgp4r1lcfxvl2qfyvkjr52vb0zyna2sxfjnfi9d9dl"))

(define rust-potential-utf-0.1.2
  (crate-source "potential_utf" "0.1.2"
                "11dm6k3krx3drbvhgjw8z508giiv0m09wzl6ghza37176w4c79z5"))

(define rust-potential-utf-0.1.4
  (crate-source "potential_utf" "0.1.4"
                "0xxg0pkfpq299wvwln409z4fk80rbv55phh3f1jhjajy5x1ljfdp"))

(define rust-powerfmt-0.2.0
  (crate-source "powerfmt" "0.2.0"
                "14ckj2xdpkhv3h6l5sdmb9f1d57z8hbfpdldjc2vl5givq2y77j3"))

(define rust-ppmd-rust-1.4.0
  (crate-source "ppmd-rust" "1.4.0"
                "092s8ncdrqdxgnxk0ii4ffs664swpnp107vriz4x2ycsl6alrjpg"))

(define rust-ppv-lite86-0.2.20
  (crate-source "ppv-lite86" "0.2.20"
                "017ax9ssdnpww7nrl1hvqh2lzncpv04nnsibmnw9nxjnaqlpp5bp"))

(define rust-ppv-lite86-0.2.21
  (crate-source "ppv-lite86" "0.2.21"
                "1abxx6qz5qnd43br1dd9b2savpihzjza8gb4fbzdql1gxp2f7sl5"))

(define rust-predicates-3.1.3
  (crate-source "predicates" "3.1.3"
                "0wrm57acvagx0xmh5xffx5xspsr2kbggm698x0vks132fpjrxld5"))

(define rust-predicates-core-1.0.9
  (crate-source "predicates-core" "1.0.9"
                "1yjz144yn3imq2r4mh7k9h0r8wv4yyjjj57bs0zwkscz24mlczkj"))

(define rust-predicates-tree-1.0.12
  (crate-source "predicates-tree" "1.0.12"
                "0p223d9y02ywwxs3yl68kziswz4da4vabz67jfhp7yqx71njvpbj"))

(define rust-pretty-0.12.5
  (crate-source "pretty" "0.12.5"
                "0mj1bwnam0ixd3dkyyly1lagxwww447g7r4h8ls90c8rhwj1a8hd"))

(define rust-pretty-assertions-1.4.1
  (crate-source "pretty_assertions" "1.4.1"
                "0v8iq35ca4rw3rza5is3wjxwsf88303ivys07anc5yviybi31q9s"
                #:snippet '(delete-file-recursively "examples")))

(define rust-prettyplease-0.2.37
  (crate-source "prettyplease" "0.2.37"
                "0azn11i1kh0byabhsgab6kqs74zyrg69xkirzgqyhz6xmjnsi727"))

(define rust-primeorder-0.13.6
  (crate-source "primeorder" "0.13.6"
                "1rp16710mxksagcjnxqjjq9r9wf5vf72fs8wxffnvhb6i6hiqgim"))

(define rust-priority-queue-2.3.1
  (crate-source "priority-queue" "2.3.1"
                "13ff7y3s9x6m9q0dazdnjz6v0b3j2iyxfjljm9cim6jql5gp027g"))

(define rust-priority-queue-2.5.0
  (crate-source "priority-queue" "2.5.0"
                "0w69s1sm91mmzhsvs9krdhhsgh282kqsjlxn6nqcn0x1vl1xfxjn"))

(define rust-priority-queue-2.7.0
  (crate-source "priority-queue" "2.7.0"
                "15pg8ms12bww1fb8hp55kvkb22ximiap3gjsxm0837rdy430964k"))

(define rust-proc-macro-crate-3.2.0
  (crate-source "proc-macro-crate" "3.2.0"
                "0yzsqnavb3lmrcsmbrdjfrky9vcbl46v59xi9avn0796rb3likwf"))

(define rust-proc-macro-crate-3.3.0
  (crate-source "proc-macro-crate" "3.3.0"
                "0d9xlymplfi9yv3f5g4bp0d6qh70apnihvqcjllampx4f5lmikpd"))

(define rust-proc-macro-crate-3.4.0
  (crate-source "proc-macro-crate" "3.4.0"
                "10v9qi51n4phn1lrj5r94kjq7yhci9jrkqnn6wpan05yjsgb3711"))

(define rust-proc-macro-error-1.0.4
  (crate-source "proc-macro-error" "1.0.4"
                "1373bhxaf0pagd8zkyd03kkx6bchzf6g0dkwrwzsnal9z47lj9fs"))

(define rust-proc-macro-error-attr-1.0.4
  (crate-source "proc-macro-error-attr" "1.0.4"
                "0sgq6m5jfmasmwwy8x4mjygx5l7kp8s4j60bv25ckv2j1qc41gm1"))

(define rust-proc-macro-error-attr2-2.0.0
  (crate-source "proc-macro-error-attr2" "2.0.0"
                "1ifzi763l7swl258d8ar4wbpxj4c9c2im7zy89avm6xv6vgl5pln"))

(define rust-proc-macro-error2-2.0.1
  (crate-source "proc-macro-error2" "2.0.1"
                "00lq21vgh7mvyx51nwxwf822w2fpww1x0z8z0q47p8705g2hbv0i"))

(define rust-proc-macro2-1.0.101
  (crate-source "proc-macro2" "1.0.101"
                "1pijhychkpl7rcyf1h7mfk6gjfii1ywf5n0snmnqs5g4hvyl7bl9"))

(define rust-proc-macro2-1.0.103
  (crate-source "proc-macro2" "1.0.103"
                "1s29bz20xl2qk5ffs2mbdqknaj43ri673dz86axdbf47xz25psay"))

(define rust-proc-macro2-1.0.105
  (crate-source "proc-macro2" "1.0.105"
                "1rvgs5qdznlrqrgicmv24nybnrnv8kyvk2vi7s52ddna1q71hpak"))

(define rust-proc-macro2-1.0.106
  (crate-source "proc-macro2" "1.0.106"
                "0d09nczyaj67x4ihqr5p7gxbkz38gxhk4asc0k8q23g9n85hzl4g"))

(define rust-proc-macro2-1.0.87
  (crate-source "proc-macro2" "1.0.87"
                "16mifsq1nqzk81qm82aszib44jsd23gpqic5z4kbmzpnvjhdmr5k"))

(define rust-proc-macro2-1.0.93
  (crate-source "proc-macro2" "1.0.93"
                "169dw9wch753if1mgyi2nfl1il77gslvh6y2q46qplprwml6m530"))

(define rust-procfs-0.17.0
  (crate-source "procfs" "0.17.0"
                "17swyjqinpb745f07dpdi7c8q37hxvhx9xmmsi2dhxaj2kc74nyc"))

(define rust-procfs-core-0.17.0
  (crate-source "procfs-core" "0.17.0"
                "1v0jdbyc1rq1x22m0wn7n4iq4h86gdls38wqfg06zc29hcnz1793"))

(define rust-prodash-31.0.0
  (crate-source "prodash" "31.0.0"
                "0k304x706f6ykvm313hrvad02x432f2wxzfrjw94alfmszi008ln"))

(define rust-profiling-1.0.17
  (crate-source "profiling" "1.0.17"
                "0wqp6i1bl7azy9270dp92srbbr55mgdh9qnk5b1y44lyarmlif1y"))

(define rust-profiling-procmacros-1.0.17
  (crate-source "profiling-procmacros" "1.0.17"
                "0nrxdh5r723raxbs136jmjx46p0c5qgai8jwz4j555mn0ad7ywaj"))

(define rust-proptest-1.10.0
  (crate-source "proptest" "1.10.0"
                "0ch5r381al5z7089j47gkyybzbgygkgld5bzfg019vxcznrnqmip"))

(define rust-proptest-1.6.0
  (crate-source "proptest" "1.6.0"
                "0l4y4bb8hffv7cys7d59qwqdmvmqjfzz0x9vblc08209clqfkjhl"))

(define rust-prost-0.14.3
  (crate-source "prost" "0.14.3"
                "0s057z9nzggzy7x4bbsiar852hg7zb81f4z4phcdb0ig99971snj"))

(define rust-prost-build-0.14.3
  (crate-source "prost-build" "0.14.3"
                "1rrf4rs74schd38jyaxglymi66vxzzg6hki00fdq7nkf0pbkng9l"))

(define rust-prost-derive-0.14.3
  (crate-source "prost-derive" "0.14.3"
                "02zvva6kb0pfvlyc4nac6gd37ncjrs8jq5scxcq4nbqkc8wh5ii7"))

(define rust-prost-reflect-0.16.3
  (crate-source "prost-reflect" "0.16.3"
                "0vpp6n8kl4hn3xapwj90qh53g4kpxr9caxkwqjphq87d87pmb55q"))

(define rust-prost-reflect-build-0.16.0
  (crate-source "prost-reflect-build" "0.16.0"
                "0a3yv3g0wc4dbs2vynjfdndzh3kp1qq0hk8kn06kkb5v60naw542"))

(define rust-prost-reflect-derive-0.16.0
  (crate-source "prost-reflect-derive" "0.16.0"
                "1gnabd2iayqb4r7cyyyjfmcvzvxh7x5mxfhr5hyd3h56kzi90vbv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-prost-types-0.14.3
  (crate-source "prost-types" "0.14.3"
                "1mrxrciryfgi6a0vmrgyj3g27r9hdhlgwkq71cgv3icbvg5w94c9"))

(define rust-psm-0.1.28
  (crate-source "psm" "0.1.28"
                "00ad2j9vbsy79civwnc86wylgibpfckjzi8vhp1gvnmpqgnjy7yi"
                #:snippet '(delete-file "src/arch/wasm32.o")))

(define rust-ptr-meta-0.3.0
  (crate-source "ptr_meta" "0.3.0"
                "147a6z4qz35gipj9k0d2yh4wygmibhaqsna59vs0d5izdpv7d7py"))

(define rust-ptr-meta-0.3.1
  (crate-source "ptr_meta" "0.3.1"
                "0yaa4bvghj0rygqjlcd4lkcid58pcywxmjzisihsz5hibbwhr6hb"))

(define rust-ptr-meta-derive-0.3.0
  (crate-source "ptr_meta_derive" "0.3.0"
                "1l9jznaz85cchixyp07v6sxcvjadsyq6lmhjbh98sk0v2pdlwhfa"))

(define rust-ptr-meta-derive-0.3.1
  (crate-source "ptr_meta_derive" "0.3.1"
                "1qbg3malg24dmiszfddd7n69g3rb7vl7nxj67gchh4ky19yqcivk"))

(define rust-pubgrub-0.3.0.d8efd77
  package:rust-pubgrub-for-pixi)

(define rust-pulldown-cmark-0.11.3
  (crate-source "pulldown-cmark" "0.11.3"
                "09a6q582pblnj8xflbx6zb29zgnwg0r6rg9wi54wdikq5k9434v7"))

(define rust-pulldown-cmark-0.13.1
  (crate-source "pulldown-cmark" "0.13.1"
                "19jmxfmcwz5z1hnp74b2nmhx4lbqhvq6ia7kwx6w82prz3xixi43"))

(define rust-pulldown-cmark-escape-0.11.0
  (crate-source "pulldown-cmark-escape" "0.11.0"
                "1bp13akkz52p43vh2ffpgv604l3xd9b67b4iykizidnsbpdqlz80"))

(define rust-purl-0.1.6
  (crate-source "purl" "0.1.6"
                "1bcnznc5rf2bdh8r5z0iw9h8irg9lsh124bjr0lds7g958kf9sv0"))

(define rust-pxfm-0.1.27
  (crate-source "pxfm" "0.1.27"
                "1a76ydn3wpl2dvyzplv3c6fkx4mkjc9ns60xas9l7alk4n1d71ki"))

(define rust-pxfm-0.1.28
  (crate-source "pxfm" "0.1.28"
                "17bbi6r9jiz9rmlj9zwjcf3qrivr33l8vwjmj9y812ysagkl385m"))

(define rust-pyproject-toml-0.13.7
  (crate-source "pyproject-toml" "0.13.7"
                "1ljzdbims6p1acin25rzyysaaqal4f2j5d8kczkljjyi7945bmzn"))

(define rust-qoi-0.4.1
  (crate-source "qoi" "0.4.1"
                "00c0wkb112annn2wl72ixyd78mf56p4lxkhlmsggx65l3v3n8vbz"
                #:snippet '(delete-file-recursively "doc")))

(define rust-quantette-0.5.1
  (crate-source "quantette" "0.5.1"
                "0x6i4nlirhzmkni0d1mm8a67gl9xa9568rxcmpwnyf8nigdfr3y9"))

(define rust-quick-error-1.2.3
  (crate-source "quick-error" "1.2.3"
                "1q6za3v78hsspisc197bg3g7rpc989qycy8ypr8ap8igv10ikl51"))

(define rust-quick-error-2.0.1
  (crate-source "quick-error" "2.0.1"
                "18z6r2rcjvvf8cn92xjhm2qc3jpd1ljvcbf12zv0k9p565gmb4x9"))

(define rust-quick-xml-0.37.5
  (crate-source "quick-xml" "0.37.5"
                "1yxpd7rc2qn6f4agfj47ps2z89vv7lvzxpzawqirix8bmyhrf7ik"))

(define rust-quick-xml-0.38.3
  (crate-source "quick-xml" "0.38.3"
                "12bvsbnnmlnq9xg9in3h3080ag3sisafgpcn7lqyzhkz93kk58j2"))

(define rust-quick-xml-0.38.4
  (crate-source "quick-xml" "0.38.4"
                "0772siy4d9vlq77842012c8cycs3y0szxkv62rh9sh2sqmc20v5n"))

(define rust-quickcheck-1.1.0
  (crate-source "quickcheck" "1.1.0"
                "02zpl1i6xkfr2kw09j3h2ig0z4n63xxx4z4a2sm6l3yv6prqkicm"))

(define rust-quinn-0.11.8
  (crate-source "quinn" "0.11.8"
                "1j02h87nfxww5mjcw4vjcnx8b70q0yinnc8xvjv82ryskii18qk2"))

(define rust-quinn-0.11.9
  (crate-source "quinn" "0.11.9"
                "086gzj666dr3slmlynkvxlndy28hahgl361d6bf93hk3i6ahmqmr"))

(define rust-quinn-proto-0.11.12
  (crate-source "quinn-proto" "0.11.12"
                "0bj2yyrf1mrg2bcj19ipsspvrj5sq0di0pz5maw5pj31j4x89ps9"))

(define rust-quinn-proto-0.11.13
  (crate-source "quinn-proto" "0.11.13"
                "0cca3mgja9p4w66f6sl1kfhj8rdf4mwsg1jxzssh9g63n14np47i"))

(define rust-quinn-proto-0.11.14
  (crate-source "quinn-proto" "0.11.14"
                "1660jkxhzi1pnywzs13ifczwrlv6ds9qds111vsnxjciqpz44js3"))

(define rust-quinn-udp-0.5.13
  (crate-source "quinn-udp" "0.5.13"
                "0w0ri3wv5g419i5dfv4qmjxh4ayc4hp77y2gy4p3axp2kqhb3szw"))

(define rust-quinn-udp-0.5.14
  (crate-source "quinn-udp" "0.5.14"
                "1gacawr17a2zkyri0r3m0lc9spzmxbq1by3ilyb8v2mdvjhcdpmd"))

(define rust-quote-1.0.37
  (crate-source "quote" "1.0.37"
                "1brklraw2g34bxy9y4q1nbrccn7bv36ylihv12c9vlcii55x7fdm"))

(define rust-quote-1.0.38
  (crate-source "quote" "1.0.38"
                "1k0s75w61k6ch0rs263r4j69b7vj1wadqgb9dia4ylc9mymcqk8f"))

(define rust-quote-1.0.41
  (crate-source "quote" "1.0.41"
                "1lg108nb57lwbqlnpsii89cchk6i8pkcvrv88xh1p7a9gdz7c9ff"))

(define rust-quote-1.0.42
  (crate-source "quote" "1.0.42"
                "0zq6yc7dhpap669m27rb4qfbiywxfah17z6fwvfccv3ys90wqf53"))

(define rust-quote-1.0.43
  (crate-source "quote" "1.0.43"
                "02n41mlr81qmczac7m5kjy51y8b7yrb8ym4ncmjycampjjjxjx6w"))

(define rust-quote-1.0.44
  (crate-source "quote" "1.0.44"
                "1r7c7hxl66vz3q9qizgjhy77pdrrypqgk4ghc7260xvvfb7ypci1"))

(define rust-quote-1.0.45
  (crate-source "quote" "1.0.45"
                "095rb5rg7pbnwdp6v8w5jw93wndwyijgci1b5lw8j1h5cscn3wj1"))

(define rust-quoted-printable-0.5.1
  (crate-source "quoted_printable" "0.5.1"
                "0wvwq6w6rdsx1yxzr7ckspff0qk0q9252dzmxrd4c0kv97c9n334"))

(define rust-r-efi-5.2.0
  (crate-source "r-efi" "5.2.0"
                "1ig93jvpqyi87nc5kb6dri49p56q7r7qxrn8kfizmqkfj5nmyxkl"))

(define rust-r-efi-5.3.0
  (crate-source "r-efi" "5.3.0"
                "03sbfm3g7myvzyylff6qaxk4z6fy76yv860yy66jiswc2m6b7kb9"))

(define rust-r-efi-6.0.0
  (crate-source "r-efi" "6.0.0"
                "1gyrl2k5fyzj9k7kchg2n296z5881lg7070msabid09asp3wkp7q"))

(define rust-radium-0.7.0
  (crate-source "radium" "0.7.0"
                "02cxfi3ky3c4yhyqx9axqwhyaca804ws46nn4gc1imbk94nzycyw"))

(define rust-radix-trie-0.2.1
  (crate-source "radix_trie" "0.2.1"
                "1zaq3im5ss03w91ij11cj97vvzc5y1f3064d9pi2ysnwziww2sf0"))

(define rust-rancor-0.1.0
  (crate-source "rancor" "0.1.0"
                "0iyr19x1aryadcyc2zwjbwmskkkjqfbvrjp4l37d3f9434bggxfa"))

(define rust-rancor-0.1.1
  (crate-source "rancor" "0.1.1"
                "1vl1y0yhw40j3g6b2h9jgkfjp0pg000cia8xashc49qm71rflqx0"))

(define rust-rand-0.10.0
  (crate-source "rand" "0.10.0"
                "1y7g1zddjzhzwg0k1nddsfyfaq89a7igpcf7q44mqv6z2frnw9mw"))

(define rust-rand-0.6.5
  (crate-source "rand" "0.6.5"
                "1jl4449jcl4wgmzld6ffwqj5gwxrp8zvx8w573g1z368qg6xlwbd"))

(define rust-rand-0.8.5
  (crate-source "rand" "0.8.5"
                "013l6931nn7gkc23jz5mm3qdhf93jjf0fg64nz2lp4i51qd8vbrl"))

(define rust-rand-0.9.2
  (crate-source "rand" "0.9.2"
                "1lah73ainvrgl7brcxx0pwhpnqa3sm3qaj672034jz8i0q7pgckd"))

(define rust-rand-chacha-0.1.1
  (crate-source "rand_chacha" "0.1.1"
                "1vxwyzs4fy1ffjc8l00fsyygpiss135irjf7nyxgq2v0lqf3lvam"))

(define rust-rand-chacha-0.3.1
  (crate-source "rand_chacha" "0.3.1"
                "123x2adin558xbhvqb8w4f6syjsdkmqff8cxwhmjacpsl1ihmhg6"))

(define rust-rand-chacha-0.9.0
  (crate-source "rand_chacha" "0.9.0"
                "1jr5ygix7r60pz0s1cv3ms1f6pd1i9pcdmnxzzhjc3zn3mgjn0nk"))

(define rust-rand-core-0.10.0
  (crate-source "rand_core" "0.10.0"
                "1flazfw1q1hbvadwzmaliplz0xnnjijdnbmzxnzdqplhfzb0z38c"))

(define rust-rand-core-0.10.0-rc-3
  (crate-source "rand_core" "0.10.0-rc-3"
                "018zrdbas4f066m9mhqvsd2l5zxg1kz798lry6g5302jq4myjvpn"))

(define rust-rand-core-0.3.1
  (crate-source "rand_core" "0.3.1"
                "0jzdgszfa4bliigiy4hi66k7fs3gfwi2qxn8vik84ph77fwdwvvs"))

(define rust-rand-core-0.4.2
  (crate-source "rand_core" "0.4.2"
                "1p09ynysrq1vcdlmcqnapq4qakl2yd1ng3kxh3qscpx09k2a6cww"))

(define rust-rand-core-0.6.4
  (crate-source "rand_core" "0.6.4"
                "0b4j2v4cb5krak1pv6kakv4sz6xcwbrmy2zckc32hsigbrwy82zc"))

(define rust-rand-core-0.9.3
  (crate-source "rand_core" "0.9.3"
                "0f3xhf16yks5ic6kmgxcpv1ngdhp48mmfy4ag82i1wnwh8ws3ncr"))

(define rust-rand-core-0.9.5
  (crate-source "rand_core" "0.9.5"
                "0g6qc5r3f0hdmz9b11nripyp9qqrzb0xqk9piip8w8qlvqkcibvn"))

(define rust-rand-hc-0.1.0
  (crate-source "rand_hc" "0.1.0"
                "1i0vl8q5ddvvy0x8hf1zxny393miyzxkwqnw31ifg6p0gdy6fh3v"))

(define rust-rand-isaac-0.1.1
  (crate-source "rand_isaac" "0.1.1"
                "027flpjr4znx2csxk7gxb7vrf9c7y5mydmvg5az2afgisp4rgnfy"))

(define rust-rand-jitter-0.1.4
  (crate-source "rand_jitter" "0.1.4"
                "16z387y46bfz3csc42zxbjq89vcr1axqacncvv8qhyy93p4xarhi"))

(define rust-rand-os-0.1.3
  (crate-source "rand_os" "0.1.3"
                "0wahppm0s64gkr2vmhcgwc0lij37in1lgfxg5rbgqlz0l5vgcxbv"))

(define rust-rand-pcg-0.1.2
  (crate-source "rand_pcg" "0.1.2"
                "0i0bdla18a8x4jn1w0fxsbs3jg7ajllz6azmch1zw33r06dv1ydb"))

(define rust-rand-xorshift-0.1.1
  (crate-source "rand_xorshift" "0.1.1"
                "0p2x8nr00hricpi2m6ca5vysiha7ybnghz79yqhhx6sl4gkfkxyb"))

(define rust-rand-xorshift-0.3.0
  (crate-source "rand_xorshift" "0.3.0"
                "13vcag7gmqspzyabfl1gr9ykvxd2142q2agrj8dkyjmfqmgg4nyj"))

(define rust-rand-xorshift-0.4.0
  (crate-source "rand_xorshift" "0.4.0"
                "0njsn25pis742gb6b89cpq7jp48v9n23a9fvks10yczwks8n4fai"))

(define rust-rand-xoshiro-0.6.0
  (crate-source "rand_xoshiro" "0.6.0"
                "1ajsic84rzwz5qr0mzlay8vi17swqi684bqvwqyiim3flfrcv5vg"))

(define rust-rand-xoshiro-0.7.0
  (crate-source "rand_xoshiro" "0.7.0"
                "0h9dv9mn703zb2z5dys7vc4rzy3az8xg99fc5m8zbnh0axkg80zp"))

(define rust-ratatui-0.28.1
  (crate-source "ratatui" "0.28.1"
                "0zd5pgx1x2bda83mjw0z2skad6rlckcz9gaq1n4jy4n0wndpzvzx"))

(define rust-ratatui-0.30.0
  (crate-source "ratatui" "0.30.0"
                "1g36h96fnr8ay7bmwplxsfa5xzsp0pdaxny8s5a68i54igxngkni"))

(define rust-ratatui-core-0.1.0
  (crate-source "ratatui-core" "0.1.0"
                "14y2pv5njy7kpzjsfn20a8vmjbhnfq5vgbgppxrszjljkahdxy2y"))

(define rust-ratatui-crossterm-0.1.0
  (crate-source "ratatui-crossterm" "0.1.0"
                "1cslvh75a29gdmz84s5sjaqd61k4s0fkjsjwn8gi4k1bcngrnz2p"))

(define rust-ratatui-macros-0.7.0
  (crate-source "ratatui-macros" "0.7.0"
                "1x1nr4wyyhchms9chj10b3wk7ribfvmd14xps2wlngp82cm39wd7"))

(define rust-ratatui-termion-0.1.0
  (crate-source "ratatui-termion" "0.1.0"
                "1y4ni61h3p672ri1n9wbjks41zfny0i195a7w48wkywihmdfibac"))

(define rust-ratatui-termwiz-0.1.0
  (crate-source "ratatui-termwiz" "0.1.0"
                "0p2l7pymlcfv9n802pd32m604m145rrpc5hv6bq9ahpds05zwxhg"))

(define rust-ratatui-widgets-0.3.0
  (crate-source "ratatui-widgets" "0.3.0"
                "1nqjcrskazvfgjkmmsifliqrvap8bw6850rlap109rnl7h1gmnyp"))

(define rust-rattler-0.39.14
  ;; TODO Unbundle resources/launcher64.exe.
  (crate-source "rattler" "0.39.14"
                "0m74ihddhhaa5mnf60x2n8ngq0f2mvxl5mfh1q3j40iilnd8acxa"))

(define rust-rattler-0.39.15
  ;; TODO Unbundle resources/launcher64.exe.
  (crate-source "rattler" "0.39.15"
                "0a4q5ws5aa7cx0i2mld26pqi452gg23pp3vx8rik7gkv0wirn9v5"))

(define rust-rattler-build-core-0.1.0
  (crate-source "rattler_build_core" "0.1.0"
                "0xhbd73q07fnxrxixysbyaa3j4lf4agd26phi40w2nk2q1sc09nf"))

(define rust-rattler-build-jinja-0.1.0
  (crate-source "rattler_build_jinja" "0.1.0"
                "076x7wdffm7n0f849py25rii4k557qr240v609gnpbgg2df78q1a"))

(define rust-rattler-build-networking-0.1.0
  (crate-source "rattler_build_networking" "0.1.0"
                "02zx8w9hgb437bad0z8jmc6gz66yg7k87py8gaxs5j60pm16vlsv"))

(define rust-rattler-build-recipe-0.1.0
  (crate-source "rattler_build_recipe" "0.1.0"
                "0c9zdvq9xvckiz3qb2smhp05n9xls1gqqsgag27c9vbcbbvzm51j"))

(define rust-rattler-build-script-0.1.0
  (crate-source "rattler_build_script" "0.1.0"
                "187v8n3wf116x98602x3z4ij5294n18s77jjjkm4wh20pi43harh"))

(define rust-rattler-build-source-cache-0.1.0
  (crate-source "rattler_build_source_cache" "0.1.0"
                "1yvk5mlq6r8w785y4l4zmqcckszi6sgs78szacapd81mc4w6amxn"))

(define rust-rattler-build-types-0.1.0
  (crate-source "rattler_build_types" "0.1.0"
                "02q6hfbhs7c95mbh5dxljfqfw0dp2rv4y506m67jlvvh9dmchz8r"))

(define rust-rattler-build-variant-config-0.1.0
  (crate-source "rattler_build_variant_config" "0.1.0"
                "192cxc7sx5kpkyg2j16ha1p5cik7hpg91j0splvwx60k8k7yfgq2"))

(define rust-rattler-build-yaml-parser-0.1.0
  (crate-source "rattler_build_yaml_parser" "0.1.0"
                "0zg12i94v6dc0s47dlkfd51hw1kyllxckldhja0bbp9rhmc6l7c4"))

(define rust-rattler-cache-0.6.13
  (crate-source "rattler_cache" "0.6.13"
                "1zvzg528sk0gpp4c6p7ppmkgk9dkbpw6xs47z48z04bs70jlvqkz"))

(define rust-rattler-cache-0.6.14
  (crate-source "rattler_cache" "0.6.14"
                "1vqxshjmgnkpnqhsilb9xr49fh36c99i4z0p7wrkik1znxrk487q"))

(define rust-rattler-conda-types-0.43.4
  (crate-source "rattler_conda_types" "0.43.4"
                "08mdqa0f9im0fxb0gvxhn3560dfcrbrfc7vi4b35x28hq4rcm5a1"))

(define rust-rattler-conda-types-0.43.5
  (crate-source "rattler_conda_types" "0.43.5"
                "0y30qxnx873g4sgswmdv8iawgf2gxd8ib3qx00gl49dibz765jnp"))

(define rust-rattler-config-0.3.2
  (crate-source "rattler_config" "0.3.2"
                "08g40b0j8rcfi4y2qq7micnsj0n2f500x9mpmn7fh8dk7yv65jkc"))

(define rust-rattler-digest-1.2.2
  (crate-source "rattler_digest" "1.2.2"
                "1zirc2jq3rmg6qqnkx9gm65l299k05k93nzr294f7walxba9y474"))

(define rust-rattler-git-0.1.0
  (crate-source "rattler_git" "0.1.0"
                "1w29m4l2vjisyd3v09rmwvwc7c1gzjbv91w5kywn387242p36d3y"))

(define rust-rattler-index-0.27.16
  (crate-source "rattler_index" "0.27.16"
                "1pwmrgz00k0hf2bqb3wzsyf499cmddv0fbmy67a4lmk47khnhk62"))

(define rust-rattler-lock-0.26.16
  (crate-source "rattler_lock" "0.26.16"
                "0mzgq8z6r24f1w4a35j3z78fv8m053jzbc7h5f2dd51hg4zv8r07"))

(define rust-rattler-macros-1.0.12
  (crate-source "rattler_macros" "1.0.12"
                "1w4d6asgmb6lz0bv4g0wj2570xxqljpjz7an44s3605fwdfd9l0q"))

(define rust-rattler-menuinst-0.2.48
  (crate-source "rattler_menuinst" "0.2.48"
                "01ajnb6hfld5i56djm25rr2y0nyd4vs2hlnrsdp43hx51jng7fzp"
                #:snippet '(for-each delete-file-recursively '("data" "test-data"))))

(define rust-rattler-menuinst-0.2.49
  (crate-source "rattler_menuinst" "0.2.49"
                "0ir5phxzv0ipn6mm6r3450ahk7ghcahfbwkawv64d7mrv8z2mj6h"
                #:snippet '(for-each delete-file-recursively '("data" "test-data"))))

(define rust-rattler-networking-0.26.1
  (crate-source "rattler_networking" "0.26.1"
                "1ny6ihhr8qzxai9msgf2gvhm0341x7aah0yx1lm14kmisp5crsy8"))

(define rust-rattler-networking-0.26.2
  (crate-source "rattler_networking" "0.26.2"
                "0d5jf6zcfx091vjcmy1b1ywfcxhdb4jfx7sha1q0hycbcz1c0kzq"))

(define rust-rattler-package-streaming-0.24.1
  (crate-source "rattler_package_streaming" "0.24.1"
                "1s08h09b1wk99z42q86a2bksjp0spi4s1nh9m0d07qplwkkxrlvv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rattler-package-streaming-0.24.2
  (crate-source "rattler_package_streaming" "0.24.2"
                "09z4gs6zw53ljr8rlhqf832wn1vi0ilx3zd4x64nsgf5lcw5kqi2"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rattler-prefix-guard-0.1.0
  (crate-source "rattler_prefix_guard" "0.1.0"
                "15xvz02lpq2h8f4zpd9vbfs9hj8xjy73fzpryhsr1fadrhz26qcf"))

(define rust-rattler-pty-0.2.9
  (crate-source "rattler_pty" "0.2.9"
                "1mwhgyyc7rva2ncl8g93xkq97vfvq77xhjba1z5var60pilmshzc"))

(define rust-rattler-redaction-0.1.13
  (crate-source "rattler_redaction" "0.1.13"
                "0yg1nnl7f5vfr2j26z2h2zxqkj0gzjm4qzva2zyalbbrv75224cn"))

(define rust-rattler-repodata-gateway-0.26.1
  (crate-source "rattler_repodata_gateway" "0.26.1"
                "02jx7r1wy4ms66290ljp03crlwb8723gn58yzr8cnanmphg611ay"))

(define rust-rattler-repodata-gateway-0.26.2
  (crate-source "rattler_repodata_gateway" "0.26.2"
                "0bwxh63xb4vg0fw8921jcn5iv0a9cf5m0cklfcr4hka4ya18g9p8"))

(define rust-rattler-s3-0.1.25
  (crate-source "rattler_s3" "0.1.25"
                "0828f7s5wzr35f283mivm9xgbzbiaxda5msrcmkflqcwhyb237hn"))

(define rust-rattler-shell-0.26.1
  (crate-source "rattler_shell" "0.26.1"
                "1z97c2qm2nb56f4lk2cnv96ikcy3qj62iqk00a58ml0wyr7pkgbb"))

(define rust-rattler-shell-0.26.2
  (crate-source "rattler_shell" "0.26.2"
                "0g8d0lxjyd622lpqm27g2i3a7g199d66c6441ibk7yl02h2ysbz9"))

(define rust-rattler-solve-4.2.5
  (crate-source "rattler_solve" "4.2.5"
                "1iq6saz8adsk6m6sv5vnr2pdzg9d5bcxs5ljs6y3001ki6yx5bp0"))

(define rust-rattler-solve-4.2.6
  (crate-source "rattler_solve" "4.2.6"
                "0s42nwrwwxd4ili48mad62w91p3cknm74c0af7agqajgdzmv3pav"))

(define rust-rattler-upload-0.4.15
  (crate-source "rattler_upload" "0.4.15"
                "0z9s99184dwl7fmz3lqa08cbm1gdzfc8aqi5rvlxmm0qc4x8fw5v"))

(define rust-rattler-virtual-packages-2.3.10
  (crate-source "rattler_virtual_packages" "2.3.10"
                "0135gqfpz11gz7d9x5j44aknvznyx7h9mjz9l1n45zrw5kgwmdbb"))

(define rust-rattler-virtual-packages-2.3.11
  (crate-source "rattler_virtual_packages" "2.3.11"
                "07rsv5qkbscvn5dbq3pliy58nir8wb7kfi0rn4p9krvh3n3dg542"))

(define rust-rav1e-0.8.1
  (crate-source "rav1e" "0.8.1"
                "0axk3ji3jmlr81svmsy5zvj8shmhpp8lz5nyghkq752xx1bdvdj3"))

(define rust-ravif-0.12.0
  (crate-source "ravif" "0.12.0"
                "11dj99rsrdjp12yn4xchxsb78prsg5s8x4smd08qmwgf1jcw2sgg"))

(define rust-rayon-1.10.0
  (crate-source "rayon" "1.10.0"
                "1ylgnzwgllajalr4v00y4kj22klq2jbwllm70aha232iah0sc65l"))

(define rust-rayon-1.11.0
  (crate-source "rayon" "1.11.0"
                "13x5fxb7rn4j2yw0cr26n7782jkc7rjzmdkg42qxk3xz0p8033rn"))

(define rust-rayon-core-1.12.1
  (crate-source "rayon-core" "1.12.1"
                "1qpwim68ai5h0j7axa8ai8z0payaawv3id0lrgkqmapx7lx8fr8l"))

(define rust-rayon-core-1.13.0
  (crate-source "rayon-core" "1.13.0"
                "14dbr0sq83a6lf1rfjq5xdpk5r6zgzvmzs5j6110vlv2007qpq92"))

(define rust-rctree-0.5.0
  (crate-source "rctree" "0.5.0"
                "0kvzahkwriawhjjb08ai7rfi77px7rpx5h83hjcx6dccyxzf4hiv"))

(define rust-rdrand-0.4.0
  (crate-source "rdrand" "0.4.0"
                "1cjq0kwx1bk7jx3kzyciiish5gqsj7620dm43dc52sr8fzmm9037"))

(define rust-redox-syscall-0.2.16
  (crate-source "redox_syscall" "0.2.16"
                "16jicm96kjyzm802cxdd1k9jmcph0db1a4lhslcnhjsvhp0mhnpv"))

(define rust-redox-syscall-0.5.11
  (crate-source "redox_syscall" "0.5.11"
                "18qijn18r10haiglv4261wb0yh1agqqlvs0nxfy8yjbpsb307wfj"))

(define rust-redox-syscall-0.5.15
  (crate-source "redox_syscall" "0.5.15"
                "1v28zzpfl6w2gpfbrl1vh64r8hqrjf3x8h57wq8n004lw3fz12ky"))

(define rust-redox-syscall-0.5.18
  (crate-source "redox_syscall" "0.5.18"
                "0b9n38zsxylql36vybw18if68yc9jczxmbyzdwyhb9sifmag4azd"))

(define rust-redox-syscall-0.5.7
  (crate-source "redox_syscall" "0.5.7"
                "07vpgfr6a04k0x19zqr1xdlqm6fncik3zydbdi3f5g3l5k7zwvcv"))

(define rust-redox-syscall-0.7.0
  (crate-source "redox_syscall" "0.7.0"
                "09zfw2jp6hgpn5pkayv9wh01sw410566qk8zwkljm7p6i44gxws9"))

(define rust-redox-syscall-0.7.1
  (crate-source "redox_syscall" "0.7.1"
                "0axziqgk7mg2cwmr03qq250z24gxhqn02cn29zi05p5d22k5m61m"))

(define rust-redox-syscall-0.7.3
  (crate-source "redox_syscall" "0.7.3"
                "05mys0g4faa5l7dqvl4y8395b42yshs2qlvysdvijlwhx1s0mrvc"))

(define rust-redox-users-0.5.0
  (crate-source "redox_users" "0.5.0"
                "0awxx66izdw6kz97r3zxrl5ms5f6dqi5l0f58mlsvlmx8wyrsvyx"))

(define rust-redox-users-0.5.2
  (crate-source "redox_users" "0.5.2"
                "1b17q7gf7w8b1vvl53bxna24xl983yn7bd00gfbii74bcg30irm4"))

(define rust-ref-cast-1.0.25
  (crate-source "ref-cast" "1.0.25"
                "0zdzc34qjva9xxgs889z5iz787g81hznk12zbk4g2xkgwq530m7k"))

(define rust-ref-cast-impl-1.0.25
  (crate-source "ref-cast-impl" "1.0.25"
                "1nkhn1fklmn342z5c4mzfzlxddv3x8yhxwwk02cj06djvh36065p"))

(define rust-reflink-copy-0.1.28
  (crate-source "reflink-copy" "0.1.28"
                "14kv7n7mx4z27yq5h9c40q024aj1cy522hjjb84pmi1r5qkyvfr3"))

(define rust-regalloc2-0.11.2
  (crate-source "regalloc2" "0.11.2"
                "16k30jbh1ag5vb4l6p43jik1dzq8pymjbiwblkj189hl32ryc1nw"))

(define rust-regex-1.11.0
  (crate-source "regex" "1.11.0"
                "1n5imk7yxam409ik5nagsjpwqvbg3f0g0mznd5drf549x1g0w81q"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-1.11.1
  (crate-source "regex" "1.11.1"
                "148i41mzbx8bmq32hsj1q4karkzzx5m60qza6gdw4pdc9qdyyi5m"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-1.11.2
  (crate-source "regex" "1.11.2"
                "04k9rzxd11hcahpyihlswy6f1zqw7lspirv4imm4h0lcdl8gvmr3"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-1.12.2
  (crate-source "regex" "1.12.2"
                "1m14zkg6xmkb0q5ah3y39cmggclsjdr1wpxfa4kf5wvm3wcw0fw4"))

(define rust-regex-1.12.3
  (crate-source "regex" "1.12.3"
                "0xp2q0x7ybmpa5zlgaz00p8zswcirj9h8nry3rxxsdwi9fhm81z1"))

(define rust-regex-automata-0.1.10
  (crate-source "regex-automata" "0.1.10"
                "0ci1hvbzhrfby5fdpf4ganhf7kla58acad9i1ff1p34dzdrhs8vc"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-automata-0.4.12
  (crate-source "regex-automata" "0.4.12"
                "1ilg4v6vad4w7v9v6byqas64x15ckmj2rk6mljxanf3l1nm6c8bj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-automata-0.4.13
  (crate-source "regex-automata" "0.4.13"
                "070z0j23pjfidqz0z89id1fca4p572wxpcr20a0qsv68bbrclxjj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-automata-0.4.14
  (crate-source "regex-automata" "0.4.14"
                "13xf7hhn4qmgfh784llcp2kzrvljd13lb2b1ca0mwnf15w9d87bf"))

(define rust-regex-automata-0.4.8
  (crate-source "regex-automata" "0.4.8"
                "18wd530ndrmygi6xnz3sp345qi0hy2kdbsa89182nwbl6br5i1rn"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-automata-0.4.9
  (crate-source "regex-automata" "0.4.9"
                "02092l8zfh3vkmk47yjc8d631zhhcd49ck2zr133prvd3z38v7l0"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-cursor-0.1.5
  (crate-source "regex-cursor" "0.1.5"
                "07d64dfcg361mn7mxahxajj5hzl7dbp2m4yjhj1ax0prsa0wg5q4"))

(define rust-regex-lite-0.1.8
  (crate-source "regex-lite" "0.1.8"
                "1njm055j5kfq0cqc6ray24wgwcw8hrzjqn8dy9b8yrayvyc2p54d"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-lite-0.1.9
  (crate-source "regex-lite" "0.1.9"
                "0wzr31ysmiy9sw48i36raqbm1iyk2xnq0lp4zbs6fzi47p3k9f6a"
                #:snippet '(delete-file-recursively "tests")))

(define rust-regex-syntax-0.6.29
  (crate-source "regex-syntax" "0.6.29"
                "1qgj49vm6y3zn1hi09x91jvgkl2b1fiaq402skj83280ggfwcqpi"))

(define rust-regex-syntax-0.8.10
  (crate-source "regex-syntax" "0.8.10"
                "02jx311ka0daxxc7v45ikzhcl3iydjbbb0mdrpc1xgg8v7c7v2fw"))

(define rust-regex-syntax-0.8.5
  (crate-source "regex-syntax" "0.8.5"
                "0p41p3hj9ww7blnbwbj9h7rwxzxg0c1hvrdycgys8rxyhqqw859b"))

(define rust-regex-syntax-0.8.8
  (crate-source "regex-syntax" "0.8.8"
                "0n7ggnpk0r32rzgnycy5xrc1yp2kq19m6pz98ch3c6dkaxw9hbbs"))

(define rust-regex-syntax-0.8.9
  (crate-source "regex-syntax" "0.8.9"
                "0k0a47r1rcl794wj8a948niakbg081s5pp5nlgcbmmr2iy3qfs59"))

(define rust-region-3.0.2
  (crate-source "region" "3.0.2"
                "19wrf7fg741jfnyz2314dv9m9hwssh816v27rpwsw2f07g8ypdp6"))

(define rust-relative-path-1.9.3
  (crate-source "relative-path" "1.9.3"
                "1limlh8fzwi21g0473fqzd6fln9iqkwvzp3816bxi31pkilz6fds"))

(define rust-rend-0.5.2
  (crate-source "rend" "0.5.2"
                "05gjxzzsajl61sgif4h0lvagmbry5rm2xak6782j3lccy9mqlpm3"))

(define rust-rend-0.5.3
  (crate-source "rend" "0.5.3"
                "1rknl9l1s3x67zizrxz1n3k8w5z7z54dqzsdlrahgwn22zrxxnna"))

(define rust-repr-offset-0.2.2
  (crate-source "repr_offset" "0.2.2"
                "1skj3cy77j7vwslnjjzgladq61z6jjvwlw89kp0zz7fjbdsp047v"))

(define rust-reqsign-0.16.5
  (crate-source "reqsign" "0.16.5"
                "00fpgvbwfiq4a0z468y17bnr1k6d5v8vhpy2hh35k9wh6nzisia3"))

(define rust-reqsign-0.18.0
  (crate-source "reqsign" "0.18.0"
                "0yva8p1sn5jafrx72sx3pws5gf0cdicv0a34z9frlqdbx9q03a69"))

(define rust-reqsign-0.18.1
  (crate-source "reqsign" "0.18.1"
                "0kw209l0a92prq4z5y76jndq0qclrbf8p830yxcnw2q0a2knnf7a"))

(define rust-reqsign-aws-v4-2.0.0
  (crate-source "reqsign-aws-v4" "2.0.0"
                "0vm22mb0jzq71ycdn0n5nghp1bdshhcjbck6p8nvi2asnkgr62f5"))

(define rust-reqsign-aws-v4-2.0.2
  (crate-source "reqsign-aws-v4" "2.0.2"
                "1wllvjbvy9zsna0k4mwkb3p3miqs0fqdkacm4fifm8rmqc3pldmb"))

(define rust-reqsign-command-execute-tokio-2.0.0
  (crate-source "reqsign-command-execute-tokio" "2.0.0"
                "1d8ndb7k6sxrydhl9v7wng54mpa2wiqnvy7bdgfszagclk5lxmw4"))

(define rust-reqsign-command-execute-tokio-2.0.2
  (crate-source "reqsign-command-execute-tokio" "2.0.2"
                "0gcb6dpaca8jplga68hi3795jh6mi4hzzf1z3s1kjcd5ag7w7slh"))

(define rust-reqsign-core-2.0.0
  (crate-source "reqsign-core" "2.0.0"
                "1v65x0zz652zlz1f8x41zfm7vmgq1vhyh6fcpj6irj286vb0fbwg"))

(define rust-reqsign-core-2.0.2
  (crate-source "reqsign-core" "2.0.2"
                "08afs8snrpvr4y83wgsr3rx6kym234xsyjrrk8k27xy086wnx9lv"))

(define rust-reqsign-file-read-tokio-2.0.0
  (crate-source "reqsign-file-read-tokio" "2.0.0"
                "1dhm9dw5yrwngnsj68da7nq9ylqkhvpqc3pi7sqi70kfpf2v8bi6"))

(define rust-reqsign-file-read-tokio-2.0.2
  (crate-source "reqsign-file-read-tokio" "2.0.2"
                "1ln8ydcfza683z63zlzdwyn6jr5rfm6hzyh7x5ym13mzcyl14bvh"))

(define rust-reqsign-http-send-reqwest-2.0.0
  (crate-source "reqsign-http-send-reqwest" "2.0.0"
                "02zb3vnvkxhw1m87w4gfyrqp8cfj18dax4cavbdpacdj0xjvpyaz"))

(define rust-reqsign-http-send-reqwest-2.0.1
  (crate-source "reqsign-http-send-reqwest" "2.0.1"
                "176dnszkbqfs3vzjy06wkn0kxpj2rbrgc6nh18hgjx4nfv76n626"))

(define rust-reqwest-0.12.22
  (crate-source "reqwest" "0.12.22"
                "0cbmfrcrk6wbg93apmji0fln1ca9322af2kc7dpa18vcgs9k3jfb"
                #:snippet '(delete-file-recursively "tests")))

(define rust-reqwest-0.12.28
  (crate-source "reqwest" "0.12.28"
                "0iqidijghgqbzl3bjg5hb4zmigwa4r612bgi0yiq0c90b6jkrpgd"))

(define rust-reqwest-0.13.1
  (crate-source "reqwest" "0.13.1"
                "0qig3k8sh6lcwygjsq89wrqkbaxff4rg180nrhq5ykl1kn603s84"))

(define rust-reqwest-0.13.2
  (crate-source "reqwest" "0.13.2"
                "00d8xyrbcp0519rr9rhl685ymb6hi3lv0i2bca5lic9s53il6gxb"))

(define rust-reqwest-middleware-0.4.2
  (crate-source "reqwest-middleware" "0.4.2"
                "0kld10iq9jf8nhsjb8mqlkzkplbl0z9vq97y6cbzxb76lql7vwap"))

(define rust-reqwest-middleware-0.4.2.7650ed7
  package:rust-reqwest-middleware-for-pixi)

(define rust-reqwest-retry-0.7.0.7650ed7
  package:rust-reqwest-middleware-for-pixi)

(define rust-reqwest-retry-0.8.0
  (crate-source "reqwest-retry" "0.8.0"
                "1xc3jsxlm913av475z43c5dmg7hlj7g99msqfkqmpzipl3ilfmqh"))

(define rust-resolv-conf-0.7.0
  (crate-source "resolv-conf" "0.7.0"
                "005sk8r1php2g41yn7fdf1sn8cafyaqm6jxia42h2v88saa47r2j"))

(define rust-resolvo-0.10.2
  (crate-source "resolvo" "0.10.2"
                "0qxi5rb3zqcx99hz86s65swmlv867yhbfcpmipw1pc6arv38b82p"))

(define rust-resvg-0.29.0
  (crate-source "resvg" "0.29.0"
                "0bm7d34zk1r3hk3n1ga22vc3q5l3zvfgs1mbrsq247l8q0cq523n"
                #:snippet '(delete-file-recursively "examples")))

(define rust-retry-policies-0.4.0
  (crate-source "retry-policies" "0.4.0"
                "070alim5nhp3bvf58cyc729kq4dmgmr8rjqf2ny72a5bdhg4fxaq"))

(define rust-retry-policies-0.5.1
  (crate-source "retry-policies" "0.5.1"
                "1gk9rkwwlzdca7n6ydyh3pycbh531vdj8drdfp5nnryz4xhbv926"))

(define rust-rfc6979-0.3.1
  (crate-source "rfc6979" "0.3.1"
                "1fzsp705b5lhwd2r9il9grc3lj6rm3b2r89vh0xv181gy5xg2hvp"))

(define rust-rfc6979-0.4.0
  (crate-source "rfc6979" "0.4.0"
                "1chw95jgcfrysyzsq6a10b1j5qb7bagkx8h0wda4lv25in02mpgq"))

(define rust-rgb-0.8.52
  (crate-source "rgb" "0.8.52"
                "1km115a9lblf9pldvx51dmmg30y8ms4ka67hvas2ndcq556qhshc"))

(define rust-rgb-0.8.53
  (crate-source "rgb" "0.8.53"
                "1i0c55whln68zs6f5qqrkbg1mzai0p3qk1mwkwzdgr9i3dw4pcs7"))

(define rust-ring-0.16.20
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "ring" "0.16.20"
                "1z682xp7v38ayq9g9nkbhhfpj6ygralmlx7wdmsfv8rnw99cylrh"))

(define rust-ring-0.17.14
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "ring" "0.17.14"
                "1dw32gv19ccq4hsx3ribhpdzri1vnrlcfqb2vj41xn4l49n9ws54"))

(define rust-rkyv-0.8.12
  (crate-source "rkyv" "0.8.12"
                "197zyd1hxn43da8m5c07h99mikx19p9nb6wsis0i6xq0dyr419im"))

(define rust-rkyv-0.8.15
  (crate-source "rkyv" "0.8.15"
                "0w1c2fcl9pw6xk9p9nxyslfkgfp8h9lyzf2nj3p3v87lnwqycc0s"))

(define rust-rkyv-derive-0.8.12
  (crate-source "rkyv_derive" "0.8.12"
                "10n44h1rdbjrfa0p3wqribpj5l0nwir6azyr6w1y0hgzfgqzb0xx"))

(define rust-rkyv-derive-0.8.15
  (crate-source "rkyv_derive" "0.8.15"
                "0vwq0f1q33hn42bii2zfp4rkrsjfdfg19crx2h3zkl51q0sbn041"))

(define rust-rlimit-0.11.0
  (crate-source "rlimit" "0.11.0"
                "1hwcp4z2snw1xkigmprv6yvjixrmh7vnnhxsdl7n3fsnkirf4ppk"))

(define rust-rmcp-0.3.2
  (crate-source "rmcp" "0.3.2"
                "10r8mkv3r2farq0clwjri20rnriqg2mrwj6vc8d1h3dyjda0s38z"))

(define rust-rmcp-macros-0.3.2
  (crate-source "rmcp-macros" "0.3.2"
                "1cgl5hwddp7dfw90mswpix2zx58x3mh4aknwkacm8zgsp09ckssa"))

(define rust-rmp-0.8.14
  (crate-source "rmp" "0.8.14"
                "1i1l6dhv7vws5vp0ikakj44fk597xi59g3j6ng1q55x3dz0xg3i2"))

(define rust-rmp-0.8.15
  (crate-source "rmp" "0.8.15"
                "033rwyzxyj5f7iviacvcz1y2wmlbadw1cma2anrwkckjsdrbxa2b"))

(define rust-rmp-serde-1.3.0
  (crate-source "rmp-serde" "1.3.0"
                "1nylmh7w2vpa1bwrnx1jfp2l4yz6i5qrmpic5zll166gfyj9kraj"))

(define rust-rmp-serde-1.3.1
  (crate-source "rmp-serde" "1.3.1"
                "0md1cx5w0hwc40nb55z3c4j26b4npkmp06k8s5vvbycfikp1py3j"))

(define rust-roff-0.2.2
  (crate-source "roff" "0.2.2"
                "1wyqz6m0pm4p6wzhwhahvcidfm7nwb38zl4q7ha940pn3w66dy48"))

(define rust-ron-0.10.1
  (crate-source "ron" "0.10.1"
                "0zvv5mbzjd5hb4zgrw71154jn6wsdlsx2vggmrrkxiw1pzvvdkmy"))

(define rust-ron-0.12.0
  (crate-source "ron" "0.12.0"
                "0cpc47zxmpmz01wxf70npyp3gdn0p66d5js98kqr661631dhqjgx"))

(define rust-ropey-1.6.1
  (crate-source "ropey" "1.6.1"
                "1dckf3likfi1my2ilqwhq2ifsm9iq8cayg6ws7fpa6nd1d11whck"))

(define rust-rops-0.1.6
  (crate-source "rops" "0.1.6"
                "17yi2vzszkprc835h7lf8c9wwh84isw4ahyqnj4zy367sklfxlzq"))

(define rust-rosvgtree-0.1.0
  (crate-source "rosvgtree" "0.1.0"
                "0l6i81zfcm1kh1a4jc40ivp622yqiiqg05kx7havimh3rqd3vhmx"))

(define rust-rowan-0.15.17
  (crate-source "rowan" "0.15.17"
                "16vpzfx41xpy7smss3dm7mrmnv9m9g1s1rnhm0gg8qzq06hf9wfl"))

(define rust-roxmltree-0.18.1
  (crate-source "roxmltree" "0.18.1"
                "00mkd2xyrxm8ap39sxpkhzdzfn2m98q3zicf6wd2f6yfa7il08w6"))

(define rust-roxmltree-0.20.0
  (crate-source "roxmltree" "0.20.0"
                "15vw91ps91wkmmgy62khf9zb63bdinvm80957dascbsw7dwvc83c"))

(define rust-roxmltree-0.21.1
  (crate-source "roxmltree" "0.21.1"
                "1fxc3jgvl2rk05bw0hj86azqg6mzlijh06gyi9pw69b1qw84p5pi"))

(define rust-rsa-0.10.0-rc.12
  (crate-source "rsa" "0.10.0-rc.12"
                "17nawky404wxvicrz7wvsh460i0qalwb27bggzvvlky3rgmb38n9"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rsa-0.9.10
  (crate-source "rsa" "0.9.10"
                "0bdikdwhcvl1gfh4637m5rdw3fgcl752aiygvzmwlgc8yl1kymxq"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rstest-0.23.0
  (crate-source "rstest" "0.23.0"
                "0d90hr3i2yajzgpzvsh6p2yjzmcb3nm8884xdbb5sswvwmdmhb0a"))

(define rust-rstest-0.26.1
  (crate-source "rstest" "0.26.1"
                "0jcxhg9mxlr2p9an14algbcq6ax7r0sk1w1kbals5aiv0qy1k8zm"))

(define rust-rstest-macros-0.23.0
  (crate-source "rstest_macros" "0.23.0"
                "0nmdm7a4ysihnh0zz6w6gqrmw205zfp7xqkb2id3858vg20afpl2"))

(define rust-rstest-macros-0.26.1
  (crate-source "rstest_macros" "0.26.1"
                "185v185wn2x3llp3nn1i7h44vi5ffnnsj8b1a32m2ygzy08m714w"))

(define rust-rusqlite-0.32.1
  (crate-source "rusqlite" "0.32.1"
                "0vlx040bppl414pbjgbp7qr4jdxwszi9krx0m63zzf2f2whvflvp"))

(define rust-russh-0.57.1
  (crate-source "russh" "0.57.1"
                "0mk931cydz22q1vdhrrva1ygjpxrhda516abl5qls7sal0qjdrmg"))

(define rust-russh-cryptovec-0.52.0
  (crate-source "russh-cryptovec" "0.52.0"
                "1ky6z0wwjk0b4lz45s8yawq1pw4d23bpv1n78jmb9xph7xcfvc2g"))

(define rust-russh-util-0.52.0
  (crate-source "russh-util" "0.52.0"
                "1dk05ki57c7k8phlfsgsl951p0wkdd3yhzdsamdv9g70vnjj9136"))

(define rust-rust-embed-8.11.0
  (crate-source "rust-embed" "8.11.0"
                "09wdk33zavfn2w3id20jidywvf4abfjg1wbfy21psdss6nwkq484"
                #:snippet '(delete-file-recursively "examples")))

(define rust-rust-embed-impl-8.11.0
  (crate-source "rust-embed-impl" "8.11.0"
                "1ancyg87vx07w5m39538bwvj3hlizk8fd15kk8argsf8qzj042fs"))

(define rust-rust-embed-utils-8.11.0
  (crate-source "rust-embed-utils" "8.11.0"
                "1cf3wmwdivxqzizav813y42ln9r9jya3q1xi6finyzzywq5yzkav"))

(define rust-rust-ini-0.21.3
  (crate-source "rust-ini" "0.21.3"
                "1iw8yss8ncygd9yx5ay5gmr2jk7vcyv1d0d5pr1jlfcncqmqsvkr"))

(define rust-rust-netrc-0.1.2
  (crate-source "rust-netrc" "0.1.2"
                "1sb3bl0aqisg7q6hxrz29s5c33m6q1qizdazz7dr57vnc9zhk63y"))

(define rust-rustc-demangle-0.1.24
  (crate-source "rustc-demangle" "0.1.24"
                "07zysaafgrkzy2rjgwqdj2a8qdpsm6zv6f5pgpk9x0lm40z9b6vi"))

(define rust-rustc-demangle-0.1.25
  (crate-source "rustc-demangle" "0.1.25"
                "0kxq6m0drr40434ch32j31dkg00iaf4zxmqg7sqxajhcz0wng7lq"))

(define rust-rustc-demangle-0.1.26
  (crate-source "rustc-demangle" "0.1.26"
                "1kja3nb0yhlm4j2p1hl8d7sjmn2g9fa1s4pj0qma5kj2lcndkxsn"))

(define rust-rustc-demangle-0.1.27
  (crate-source "rustc-demangle" "0.1.27"
                "17f0jl6lgsy8kwxdzxp3s2wmipvlpna03kkc4vkqr1gwv5lqh2xm"))

(define rust-rustc-hash-1.1.0
  (crate-source "rustc-hash" "1.1.0"
                "1qkc5khrmv5pqi5l5ca9p5nl5hs742cagrndhbrlk3dhlrx3zm08"))

(define rust-rustc-hash-2.1.1
  (crate-source "rustc-hash" "2.1.1"
                "03gz5lvd9ghcwsal022cgkq67dmimcgdjghfb5yb5d352ga06xrm"))

(define rust-rustc-hash-2.1.2
  (crate-source "rustc-hash" "2.1.2"
                "1gjdc5bw9982cj176jvgz9rrqf9xvr1q1ddpzywf5qhs7yzhlc4l"))

(define rust-rustc-version-0.4.1
  (crate-source "rustc_version" "0.4.1"
                "14lvdsmr5si5qbqzrajgb6vfn69k0sfygrvfvr2mps26xwi3mjyg"))

(define rust-rusticata-macros-4.1.0
  (crate-source "rusticata-macros" "4.1.0"
                "0ch67lljmgl5pfrlb90bl5kkp2x6yby1qaxnpnd0p5g9xjkc9w7s"))

(define rust-rustix-0.38.37
  (crate-source "rustix" "0.38.37"
                "04b8f99c2g36gyggf4aphw8742k2b1vls3364n2z493whj5pijwa"))

(define rust-rustix-0.38.43
  (crate-source "rustix" "0.38.43"
                "1xjfhdnmqsbwnfmm77vyh7ldhqx0g9waqm4982404d7jdgp93257"))

(define rust-rustix-0.38.44
  (crate-source "rustix" "0.38.44"
                "0m61v0h15lf5rrnbjhcb9306bgqrhskrqv7i1n0939dsw8dbrdgx"))

(define rust-rustix-1.0.8
  (crate-source "rustix" "1.0.8"
                "1j6ajqi61agdnh1avr4bplrsgydjw1n4mycdxw3v8g94pyx1y60i"))

(define rust-rustix-1.1.2
  (crate-source "rustix" "1.1.2"
                "0gpz343xfzx16x82s1x336n0kr49j02cvhgxdvaq86jmqnigh5fd"))

(define rust-rustix-1.1.3
  (crate-source "rustix" "1.1.3"
                "0d0z2zcw4rwzni1hm8snw8xdxwwrij336m31c4ghq66cghj9wv0l"))

(define rust-rustix-1.1.4
  (crate-source "rustix" "1.1.4"
                "14511f9yjqh0ix07xjrjpllah3325774gfwi9zpq72sip5jlbzmn"))

(define rust-rustls-0.20.9
  (crate-source "rustls" "0.20.9"
                "16byazb8jfr06kgbijy92bdk0ila806g6a00a6l9x64mqpgf700v"
                #:snippet
                '(begin
                   (delete-file-recursively "src/testdata")
                   (for-each delete-file (find-files "." "\\.bin")))))

(define rust-rustls-0.21.12
  (crate-source "rustls" "0.21.12"
                "0gjdg2a9r81sdwkyw3n5yfbkrr6p9gyk3xr2kcsr3cs83x6s2miz"
                #:snippet
                '(begin
                   (delete-file-recursively "src/testdata")
                   (for-each delete-file (find-files "." "\\.bin")))))

(define rust-rustls-0.23.29
  (crate-source "rustls" "0.23.29"
                "1lcvzvzqk8xx8jzg0x5v3mkqgwkwr7v6zdq8zw8rp6xj74h3i494"))

(define rust-rustls-0.23.35
  (crate-source "rustls" "0.23.35"
                "13xxk2qqchibd7pr0laqq6pzayx9xm4rb45d8rz68kvxday58gsk"))

(define rust-rustls-0.23.36
  (crate-source "rustls" "0.23.36"
                "06w0077ssk3blpp93613lkny046mwj0nhxjgc7cmg9nf70yz6rf6"))

(define rust-rustls-0.23.37
  (crate-source "rustls" "0.23.37"
                "193k5h0wcih6ghvkrxyzwncivr1bd3a8yw3lzp13pzfcbz5jb03m"))

(define rust-rustls-native-certs-0.6.3
  (crate-source "rustls-native-certs" "0.6.3"
                "007zind70rd5rfsrkdcfm8vn09j8sg02phg9334kark6rdscxam9"))

(define rust-rustls-native-certs-0.8.1
  (crate-source "rustls-native-certs" "0.8.1"
                "1ls7laa3748mkn23fmi3g4mlwk131lx6chq2lyc8v2mmabfz5kvz"))

(define rust-rustls-native-certs-0.8.3
  (crate-source "rustls-native-certs" "0.8.3"
                "0qrajg2n90bcr3bcq6j95gjm7a9lirfkkdmjj32419dyyzan0931"))

(define rust-rustls-pemfile-1.0.4
  (crate-source "rustls-pemfile" "1.0.4"
                "1324n5bcns0rnw6vywr5agff3rwfvzphi7rmbyzwnv6glkhclx0w"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rustls-pki-types-1.12.0
  (crate-source "rustls-pki-types" "1.12.0"
                "0yawbdpix8jif6s8zj1p2hbyb7y3bj66fhx0y7hyf4qh4964m6i2"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rustls-pki-types-1.13.1
  (crate-source "rustls-pki-types" "1.13.1"
                "134hjrwxzrkiag11psaml4gv75f4a9m307cc8rr05fjlbyfhz33h"))

(define rust-rustls-pki-types-1.14.0
  (crate-source "rustls-pki-types" "1.14.0"
                "1p9zsgslvwzzkzhm6bqicffqndr4jpx67992b0vl0pi21a5hy15y"))

(define rust-rustls-platform-verifier-0.5.3
  (crate-source "rustls-platform-verifier" "0.5.3"
                "1hdc6h6p89x7bz3jsxj9xj7wv1swg4qqpp238i0cb3j0fvd7qy0r"
                #:snippet '(delete-file-recursively "src/tests")))

(define rust-rustls-platform-verifier-0.6.2
  (crate-source "rustls-platform-verifier" "0.6.2"
                "110pqkn3px9115pb6h6a23cq738v29gbp559dfvpmbibqzmzx68x"
                #:snippet '(delete-file-recursively "src/tests")))

(define rust-rustls-platform-verifier-android-0.1.1
  (crate-source "rustls-platform-verifier-android" "0.1.1"
                "13vq6sxsgz9547xm2zbdxiw8x7ad1g8n8ax6xvxsjqszk7q6awgq"
                #:snippet '(delete-file-recursively "maven")))

(define rust-rustls-webpki-0.101.7
  (crate-source "rustls-webpki" "0.101.7"
                "0rapfhpkqp75552i8r0y7f4vq7csb4k7gjjans0df73sxv8paqlb"
                #:snippet '(delete-file-recursively "tests")))

(define rust-rustls-webpki-0.103.10
  (crate-source "rustls-webpki" "0.103.10"
                "1vyipcdbazvhl6kyi1m8n0bg98sk25iv12bby2xcly653awb4cyz"))

(define rust-rustls-webpki-0.103.4
  (crate-source "rustls-webpki" "0.103.4"
                "1z4jmmgasjgk9glb160a66bshvgifa64mgfjrkqp7dy1w158h5qa"))

(define rust-rustls-webpki-0.103.8
  (crate-source "rustls-webpki" "0.103.8"
                "0lpymb84bi5d2pm017n39nbiaa5cd046hgz06ir29ql6a8pzmz9g"))

(define rust-rustls-webpki-0.103.9
  (crate-source "rustls-webpki" "0.103.9"
                "0lwg1nnyv7pp2lfwwjhy81bxm233am99jnsp3iymdhd6k8827pyp"))

(define rust-rustversion-1.0.17
  (crate-source "rustversion" "1.0.17"
                "1mm3fckyvb0l2209in1n2k05sws5d9mpkszbnwhq3pkq8apjhpcm"))

(define rust-rustversion-1.0.19
  (crate-source "rustversion" "1.0.19"
                "1m39qd65jcd1xgqzdm3017ppimiggh2446xngwp1ngr8hjbmpi7p"))

(define rust-rustversion-1.0.21
  (crate-source "rustversion" "1.0.21"
                "07bb1xx05hhwpnl43sqrhsmxyk5sd5m5baadp19nxp69s9xij3ca"))

(define rust-rustversion-1.0.22
  (crate-source "rustversion" "1.0.22"
                "0vfl70jhv72scd9rfqgr2n11m5i9l1acnk684m2w83w0zbqdx75k"))

(define rust-rusty-fork-0.3.0
  (crate-source "rusty-fork" "0.3.0"
                "0kxwq5c480gg6q0j3bg4zzyfh2kwmc3v2ba94jw8ncjc8mpcqgfb"))

(define rust-rusty-fork-0.3.1
  (crate-source "rusty-fork" "0.3.1"
                "1qkf9rvz2irb1wlbkrhrns8n9hnax48z1lgql5nqyr2fyagzfsyc"))

(define rust-rustybuzz-0.20.1
  (crate-source "rustybuzz" "0.20.1"
                "00hp1gwykjfli258zs7lqg8p2zdh94dv2mw8zx7f73m0z2b7qg7x"))

(define rust-rustybuzz-0.7.0
  (crate-source "rustybuzz" "0.7.0"
                "0siamd66ia90ckmxszapxy280j1lhq0r2xlmndqy5gk1w91dyaqn"))

(define rust-rustyline-14.0.0
  (crate-source "rustyline" "14.0.0"
                "0qvyckd5hbi2cf6kw4bsng6vb6rb9dzjfy24dndzszm3dn9yh0vq"))

(define rust-rustyline-derive-0.10.0
  (crate-source "rustyline-derive" "0.10.0"
                "0lfr25qdrn0awccq999d6g8m7bhsyxbkliibdpzimbzniff9bbz5"))

(define rust-ryu-1.0.18
  (crate-source "ryu" "1.0.18"
                "17xx2s8j1lln7iackzd9p0sv546vjq71i779gphjq923vjh5pjzk"))

(define rust-ryu-1.0.20
  (crate-source "ryu" "1.0.20"
                "07s855l8sb333h6bpn24pka5sp7hjk2w667xy6a0khkf6sqv5lr8"))

(define rust-ryu-1.0.22
  (crate-source "ryu" "1.0.22"
                "1139acr2kd4n8p36bp1n42xrpaphn6dhwklnazh8hpdnfps4q3x5"))

(define rust-ryu-1.0.23
  (crate-source "ryu" "1.0.23"
                "0zs70sg00l2fb9jwrf6cbkdyscjs53anrvai2hf7npyyfi5blx4p"))

(define rust-ryu-js-0.2.2
  (crate-source "ryu-js" "0.2.2"
                "0zqf0ypy6dl26bz4aigqvrvn6wfqx4iy9mi2i9km6kgdphkgq635"))

(define rust-ryu-js-1.0.2
  (crate-source "ryu-js" "1.0.2"
                "05gaq3mraijpinin02cxanpfjcic28z6f8wjnq1hkyyng0b66afx"))

(define rust-safe-arch-0.7.4
  (crate-source "safe_arch" "0.7.4"
                "08sk47n1kcm5w2di6bpgi2hsw8r2caz2230pwqvbdqfv5pl2vc4n"))

(define rust-safe-arch-0.9.3
  (crate-source "safe_arch" "0.9.3"
                "1pfz0zib1xrfzklksan08hyw9spi9h3z40zsf1vpbzi9bk41d5b2"))

(define rust-salsa20-0.10.2
  (crate-source "salsa20" "0.10.2"
                "04w211x17xzny53f83p8f7cj7k2hi8zck282q5aajwqzydd2z8lp"))

(define rust-same-file-1.0.6
  (crate-source "same-file" "1.0.6"
                "00h5j1w87dmhnvbv9l8bic3y7xxsnjmssvifw2ayvgx9mb1ivz4k"))

(define rust-scc-2.4.0
  (crate-source "scc" "2.4.0"
                "1k2nwz3bysf1s3r5g437vq9xfm9i4sadfzn5c0k8xx7ynx3g1rj6"))

(define rust-schannel-0.1.26
  (crate-source "schannel" "0.1.26"
                "1hfip5mdwqcfnmrnkrq9d8zwy6bssmf6rfm2441nk83ghbjpn8h1"
                #:snippet '(delete-file-recursively "test")))

(define rust-schannel-0.1.27
  (crate-source "schannel" "0.1.27"
                "0gbbhy28v72kd5iina0z2vcdl3vz63mk5idvkzn5r52z6jmfna8z"
                #:snippet '(delete-file-recursively "test")))

(define rust-schannel-0.1.28
  (crate-source "schannel" "0.1.28"
                "1qb6s5gyxfz2inz753a4z3mc1d266mwvz0c5w7ppd3h44swq27c9"
                #:snippet '(delete-file-recursively "test")))

(define rust-schannel-0.1.29
  (crate-source "schannel" "0.1.29"
                "0ffrzz5vf2s3gnzvphgb5gg8fqifvryl07qcf7q3x1scj3jbghci"))

(define rust-schemars-0.9.0
  (crate-source "schemars" "0.9.0"
                "0pqncln5hqbzbl2r3yayyr4a82jjf93h2cfxrn0xamvx77wr3lac"))

(define rust-schemars-1.0.4
  (crate-source "schemars" "1.0.4"
                "1l7w773jfk6mz0v8wpahp60aslksjijlbm65ysi4y5mwj520rll2"))

(define rust-schemars-1.1.0
  (crate-source "schemars" "1.1.0"
                "12bjw76926x47l3fpmm3harq8gyn5i5hr1wpp8v3flz8sirf2n4m"))

(define rust-schemars-1.2.1
  (crate-source "schemars" "1.2.1"
                "1k16qzpdpy6p9hrh18q2l6cwawxzyqi25f8masa13l0wm8v2zd52"))

(define rust-schemars-derive-1.0.4
  (crate-source "schemars_derive" "1.0.4"
                "107sprdfa5kacifxq41qv5ccv7a78msxyr8ikz0qs4qxdlwj1l1k"))

(define rust-schemars-derive-1.2.1
  (crate-source "schemars_derive" "1.2.1"
                "0zrh1ckcc63sqy5hyhnh2lbxh4vmbij2z4f1g5za1vmayi85n4bx"))

(define rust-scoped-tls-1.0.1
  (crate-source "scoped-tls" "1.0.1"
                "15524h04mafihcvfpgxd8f4bgc3k95aclz8grjkg9a0rxcvn9kz1"))

(define rust-scopeguard-1.2.0
  (crate-source "scopeguard" "1.2.0"
                "0jcz9sd47zlsgcnm1hdw0664krxwb5gczlif4qngj2aif8vky54l"))

(define rust-scroll-0.13.0
  (crate-source "scroll" "0.13.0"
                "1pbs3vxhrxcvj9hbjw4hiijbqlz0lkfxc9351mv34hcb4ka7q9f1"))

(define rust-scroll-derive-0.13.0
  (crate-source "scroll_derive" "0.13.0"
                "0vn0h2m25lqmc4i61gkdvaj9izpvgk68w7gip8dnjmvvqa84zz12"))

(define rust-scroll-derive-0.13.1
  (crate-source "scroll_derive" "0.13.1"
                "0zd6xq7ffz8nbyjyl603dq16h5d8v95ljl89aw86daqk4gkfyxpd"))

(define rust-scrypt-0.11.0
  (crate-source "scrypt" "0.11.0"
                "07zxfaqpns9jn0mnxm7wj3ksqsinyfpirkav1f7kc2bchs2s65h5"))

(define rust-sct-0.7.1
  (crate-source "sct" "0.7.1"
                "056lmi2xkzdg1dbai6ha3n57s18cbip4pnmpdhyljli3m99n216s"
                #:snippet '(delete-file-recursively "src/testdata")))

(define rust-sdd-3.0.10
  (crate-source "sdd" "3.0.10"
                "1jj1brjjasx7r3lf6iyhhrpglx47vzr0z1qi1n0fcszjzv5wy3a9"))

(define rust-seahash-4.1.0
  (crate-source "seahash" "4.1.0"
                "0sxsb64np6bvnppjz5hg4rqpnkczhsl8w8kf2a5lr1c08xppn40w"
                #:snippet '(delete-file "logo.png")))

(define rust-sec1-0.3.0
  (crate-source "sec1" "0.3.0"
                "0a09lk5w3nyggpyz54m10nnlg9v8qbh6kw3v1bgla31988c4rqiv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sec1-0.7.3
  (crate-source "sec1" "0.7.3"
                "1p273j8c87pid6a1iyyc7vxbvifrw55wbxgr0dh3l8vnbxb7msfk"
                #:snippet '(delete-file-recursively "tests")))

(define rust-secrecy-0.10.3
  (crate-source "secrecy" "0.10.3"
                "0nmfsf9qm8921v2jliz08bj8zrryqar4gj3d6irqfc3kaj2az4g8"))

(define rust-secret-service-4.0.0
  (crate-source "secret-service" "4.0.0"
                "1m5zkmmhg1wv67g4lr6pqjyqg3yrh3b8bgpw1ykf06qqkbcmmlz4"))

(define rust-secret-service-5.0.0
  (crate-source "secret-service" "5.0.0"
                "0aszdngywnbr9ymdaq1rj266an9l9rv7krcdh3n9wcvaj6gggkyw"))

(define rust-secret-service-5.1.0
  (crate-source "secret-service" "5.1.0"
                "051wcbid9plwwjw71zvngilszamr6r0ljaas4mvh1bs7c3wdfqls"))

(define rust-security-framework-2.11.1
  (crate-source "security-framework" "2.11.1"
                "00ldclwx78dm61v7wkach9lcx76awlrv0fdgjdwch4dmy12j4yw9"))

(define rust-security-framework-3.2.0
  (crate-source "security-framework" "3.2.0"
                "05mkrddi9i18h9p098d0iimqv1xxz0wd8mbgpbvh9jj67x0205r7"))

(define rust-security-framework-3.5.1
  (crate-source "security-framework" "3.5.1"
                "1vz6pf5qjgx8s0hg805hq6qbcqnll6fs63irvrpgcc7qx91p6adk"))

(define rust-security-framework-3.6.0
  (crate-source "security-framework" "3.6.0"
                "0f7cajmxfkxijl4g0blidqp0vyc4ndyc2wj3xslc6j39dn58jyyi"))

(define rust-security-framework-3.7.0
  (crate-source "security-framework" "3.7.0"
                "07fd0j29j8yczb3hd430vwz784lx9knb5xwbvqna1nbkbivvrx5p"))

(define rust-security-framework-sys-2.12.0
  (crate-source "security-framework-sys" "2.12.0"
                "1dml0lp9lrvvi01s011lyss5kzzsmakaamdwsxr0431jd4l2jjpa"))

(define rust-security-framework-sys-2.14.0
  (crate-source "security-framework-sys" "2.14.0"
                "0chwn01qrnvs59i5220bymd38iddy4krbnmfnhf4k451aqfj7ns9"))

(define rust-security-framework-sys-2.15.0
  (crate-source "security-framework-sys" "2.15.0"
                "1h6mijxnfrwvl1y4dzwn3m877j6dqp9qn3g37i954j5czazhq7yc"))

(define rust-security-framework-sys-2.16.0
  (crate-source "security-framework-sys" "2.16.0"
                "06p6x6s8jysrkay1glazxl0r3drwsxwrhjh30lka9acjn1rqc71j"))

(define rust-security-framework-sys-2.17.0
  (crate-source "security-framework-sys" "2.17.0"
                "1qr0w0y9iwvmv3hwg653q1igngnc5b74xcf0679cbv23z0fnkqkc"))

(define rust-self-cell-0.10.3
  (crate-source "self_cell" "0.10.3"
                "0pci3zh23b7dg6jmlxbn8k4plb7hcg5jprd1qiz0rp04p1ilskp1"))

(define rust-self-cell-1.2.2
  (crate-source "self_cell" "1.2.2"
                "12cdmh9p2h72rmw923kj841jji4k0vrykihvx19fn059az8pcbmi"))

(define rust-self-replace-1.5.0
  (crate-source "self-replace" "1.5.0"
                "1drganasvf5b0x6c9g60jkfhzjc9in3r6cznjfw0lhmbbrdq3v03"))

(define rust-self-update-0.42.0
  (crate-source "self_update" "0.42.0"
                "0p3vwhj44z75z44722z4x4py3xmq351bnir9zclwrnp0xj3c0cnq"))

(define rust-semver-1.0.23
  (crate-source "semver" "1.0.23"
                "12wqpxfflclbq4dv8sa6gchdh92ahhwn4ci1ls22wlby3h57wsb1"))

(define rust-semver-1.0.26
  (crate-source "semver" "1.0.26"
                "1l5q2vb8fjkby657kdyfpvv40x2i2xqq9bg57pxqakfj92fgmrjn"))

(define rust-semver-1.0.27
  (crate-source "semver" "1.0.27"
                "1qmi3akfrnqc2hfkdgcxhld5bv961wbk8my3ascv5068mc5fnryp"))

(define rust-send-wrapper-0.4.0
  (crate-source "send_wrapper" "0.4.0"
                "1l7s28vfnwdbjyrrk3lx81jy4f0dcrv4iwyah2wj6vndxhqxaf7n"))

(define rust-serde-1.0.210
  (crate-source "serde" "1.0.210"
                "0flc0z8wgax1k4j5bf2zyq48bgzyv425jkd5w0i6wbh7f8j5kqy8"))

(define rust-serde-1.0.219
  (crate-source "serde" "1.0.219"
                "1dl6nyxnsi82a197sd752128a4avm6mxnscywas1jq30srp2q3jz"))

(define rust-serde-1.0.228
  (crate-source "serde" "1.0.228"
                "17mf4hhjxv5m90g42wmlbc61hdhlm6j9hwfkpcnd72rpgzm993ls"))

(define rust-serde-bytes-0.11.19
  (crate-source "serde_bytes" "0.11.19"
                "1a1y1v0r9akqyvprxnmpgc0i8wybqqpvgi01mi8qxn3rkrq41m55"))

(define rust-serde-core-1.0.228
  (crate-source "serde_core" "1.0.228"
                "1bb7id2xwx8izq50098s5j2sqrrvk31jbbrjqygyan6ask3qbls1"))

(define rust-serde-derive-1.0.210
  (crate-source "serde_derive" "1.0.210"
                "07yzy4wafk79ps0hmbqmsqh5xjna4pm4q57wc847bb8gl3nh4f94"))

(define rust-serde-derive-1.0.219
  (crate-source "serde_derive" "1.0.219"
                "001azhjmj7ya52pmfiw4ppxm16nd44y15j2pf5gkcwrcgz7pc0jv"))

(define rust-serde-derive-1.0.228
  (crate-source "serde_derive" "1.0.228"
                "0y8xm7fvmr2kjcd029g9fijpndh8csv5m20g4bd76w8qschg4h6m"))

(define rust-serde-derive-internals-0.29.1
  (crate-source "serde_derive_internals" "0.29.1"
                "04g7macx819vbnxhi52cx0nhxi56xlhrybgwybyy7fb9m4h6mlhq"))

(define rust-serde-ignored-0.1.14
  (crate-source "serde_ignored" "0.1.14"
                "163pn25nd2g0n28ksm0bwdx79vp6pbf20nln8vkhcgl5ygazyp8i"))

(define rust-serde-json-1.0.137
  (crate-source "serde_json" "1.0.137"
                "0sql0gndrw2miw440sl0m2lrk6bsxyxrmlnpma52k6dzd9pgn34k"))

(define rust-serde-json-1.0.145
  (crate-source "serde_json" "1.0.145"
                "1767y6kxjf7gwpbv8bkhgwc50nhg46mqwm9gy9n122f7v1k6yaj0"))

(define rust-serde-json-1.0.149
  (crate-source "serde_json" "1.0.149"
                "11jdx4vilzrjjd1dpgy67x5lgzr0laplz30dhv75lnf5ffa07z43"))

(define rust-serde-json-canonicalizer-0.3.2
  (crate-source "serde_json_canonicalizer" "0.3.2"
                "1wj9ar6g9zn7b2aly9cc7vyysrw1rmbm230qlnzsynbjjad32lpy"))

(define rust-serde-path-to-error-0.1.20
  (crate-source "serde_path_to_error" "0.1.20"
                "0mxls44p2ycmnxh03zpnlxxygq42w61ws7ir7r0ba6rp5s1gza8h"))

(define rust-serde-plain-1.0.2
  (crate-source "serde_plain" "1.0.2"
                "0l4d4nbw00pz6n43icrc605bhgynfmlyq39sn8i10qasnrnzrqcw"))

(define rust-serde-regex-1.1.0
  (crate-source "serde_regex" "1.1.0"
                "1pxsnxb8c198szghk1hvzvhva36w2q5zs70hqkmdf5d89qd6y4x8"))

(define rust-serde-repr-0.1.20
  (crate-source "serde_repr" "0.1.20"
                "1755gss3f6lwvv23pk7fhnjdkjw7609rcgjlr8vjg6791blf6php"))

(define rust-serde-spanned-0.6.9
  (crate-source "serde_spanned" "0.6.9"
                "18vmxq6qfrm110caszxrzibjhy2s54n1g5w1bshxq9kjmz7y0hdz"))

(define rust-serde-spanned-1.0.0
  (crate-source "serde_spanned" "1.0.0"
                "10rv91337k8x8zmfir4h8aiwmwgkq07gdv7h0jxhcwwgk10lqws0"))

(define rust-serde-spanned-1.0.3
  (crate-source "serde_spanned" "1.0.3"
                "14j32cqcs6jjdl1c111lz6s0hr913dnmy2kpfd75k2761ym4ahz2"))

(define rust-serde-spanned-1.0.4
  (crate-source "serde_spanned" "1.0.4"
                "0xkp0qdzams5sqwndbw3xrhf4c0bb5r46w2ywkp1aqsdb8ggkfzq"))

(define rust-serde-untagged-0.1.9
  (crate-source "serde-untagged" "0.1.9"
                "0n2hdjzas7w949klw1rpfzmpc9sm4sz9sa664jz969id9a5g9ypr"))

(define rust-serde-urlencoded-0.7.1
  (crate-source "serde_urlencoded" "0.7.1"
                "1zgklbdaysj3230xivihs30qi5vkhigg323a9m62k8jwf4a1qjfk"))

(define rust-serde-value-0.7.0
  (crate-source "serde-value" "0.7.0"
                "0b18ngk7n4f9zmwsfdkhgsp31192smzyl5z143qmx1qi28sa78gk"))

(define rust-serde-with-3.16.1
  (crate-source "serde_with" "3.16.1"
                "1rz2824yhfn5n5vxmnnk01x7d3xrf2122jinw0wd4h3lh3r3g8jg"))

(define rust-serde-with-3.17.0
  (crate-source "serde_with" "3.17.0"
                "1ff3pzf4dyxl9pv2ffv35djk6rnks1czp5ijj1nlfsxwwwy2h6rq"))

(define rust-serde-with-macros-3.16.1
  (crate-source "serde_with_macros" "3.16.1"
                "0v3hfn474ny4as1gwvqgrhjzk9p5959gjl5bf0gi4ad61k5f7a2j"))

(define rust-serde-with-macros-3.17.0
  (crate-source "serde_with_macros" "3.17.0"
                "1q17icvf0mcl752my58fx9is9jgf4f2cl7dbsrp31jy8fc2y7m56"))

(define rust-serde-yaml-0.9.34+deprecated
  (crate-source "serde_yaml" "0.9.34+deprecated"
                "0isba1fjyg3l6rxk156k600ilzr8fp7crv82rhal0rxz5qd1m2va"))

(define rust-serdect-0.4.2
  (crate-source "serdect" "0.4.2"
                "01pcs5jycxxgrczgrzkri98ms2dm0277drad1nrrjmdxbvks7x4s"))

(define rust-serial-test-3.3.1
  (crate-source "serial_test" "3.3.1"
                "0mg58nhlrcnqvl6l5zvap9b3fjygzxgp1w6z8jxvghsg30z382qd"))

(define rust-serial-test-derive-3.3.1
  (crate-source "serial_test_derive" "3.3.1"
                "10vcqazy5jl2a90dqhgfpinwdlibgvla0jndwib77dwg4mzl4l3g"))

(define rust-serial2-0.2.33
  (crate-source "serial2" "0.2.33"
                "0g3g1jhjnwabgysd6p70jcqbxw3y8hywbqx15i4p3rr5isk6ziwc"))

(define rust-sevenz-rust-0.6.1
  (crate-source "sevenz-rust" "0.6.1"
                "1vzgznv5sjsjxjspwwdkhx6zr7x8xcch1irgg3f40iffxkqjqj16"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-sevenz-rust2-0.19.4
  (crate-source "sevenz-rust2" "0.19.4"
                "0v03hi1g9b7h9dkz0zkvq6aj4crv9ik9c040mlw2lfihpfv5chj1"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-sevenz-rust2-0.20.1
  (crate-source "sevenz-rust2" "0.20.1"
                "18jiaav64pii459s8pxgrri919w5crwhlnz3n4kxg9pmssa6n4k5"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-sha-1-0.10.1
  (crate-source "sha-1" "0.10.1"
                "1700fs5aiiailpd5h0ax4sgs2ngys0mqf3p4j0ry6j2p2zd8l1gm"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha1-0.10.6
  (crate-source "sha1" "0.10.6"
                "1fnnxlfg08xhkmwf2ahv634as30l1i3xhlhkvxflmasi5nd85gz3"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha1-0.11.0-rc.5
  (crate-source "sha1" "0.11.0-rc.5"
                "02kmrfgyimqgvfrw802r8h0hz5868x69qqr6i46vw9n1yd9745iv"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha1-checked-0.10.0
  (crate-source "sha1-checked" "0.10.0"
                "08s4h1drgwxzfn1mk11rn0r9i0rbjra1m0l2c0fbngij1jn9kxc9"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha2-0.10.9
  (crate-source "sha2" "0.10.9"
                "10xjj843v31ghsksd9sl9y12qfc48157j1xpb8v1ml39jy0psl57"
                #:snippet '(delete-file-recursively "tests")))

(define rust-sha2-0.11.0-rc.5
  (crate-source "sha2" "0.11.0-rc.5"
                "0900bm3n9lq0md96q5yabykfr071sza0nhfq221x5an85lg3npvw"))

(define rust-sha2-asm-0.6.4
  (crate-source "sha2-asm" "0.6.4"
                "1ay1vai08d802avl41r0s6r1nrcnzv7jnj5xna34d03mc56j2idq"))

(define rust-sharded-slab-0.1.7
  (crate-source "sharded-slab" "0.1.7"
                "1xipjr4nqsgw34k7a2cgj9zaasl2ds6jwn89886kww93d32a637l"))

(define rust-shared-child-1.1.1
  (crate-source "shared_child" "1.1.1"
                "1xykpvl6dyvvprvz5s0kmvd14rkqcv6rwbwyjqcz0l5w6ncjsdhy"))

(define rust-shared-library-0.1.9
  (crate-source "shared_library" "0.1.9"
                "04fs37kdak051hm524a360978g58ayrcarjsbf54vqps5c7px7js"))

(define rust-shared-thread-0.2.0
  (crate-source "shared_thread" "0.2.0"
                "1c1876bs2y9cz4037qw5rssxcciyc82aqcg33183yhmmzibn1f2j"))

(define rust-shared-vector-0.4.5
  (crate-source "shared_vector" "0.4.5"
                "18kjcv1fbm7xf7gd0b89n52gzqm3q86i806pd4g2gkxgm7zaqfk7"))

(define rust-shell-escape-0.1.5
  (crate-source "shell-escape" "0.1.5"
                "0kqq83dk0r1fqj4cfzddpxrni2hpz5i1y607g366c4m9iyhngfs5"))

(define rust-shell-words-1.1.0
  (crate-source "shell-words" "1.1.0"
                "1plgwx8r0h5ismbbp6cp03740wmzgzhip85k5hxqrrkaddkql614"))

(define rust-shell-words-1.1.1
  (crate-source "shell-words" "1.1.1"
                "0xzd5p53xl0ndnk63r0by52rhdrh6pd37szfxszkg73zb6ffcvyw"))

(define rust-shellexpand-3.1.1
  (crate-source "shellexpand" "3.1.1"
                "1fwhid2r117rbis2f6lj8mpfjf0w6lq6nqfxjha86cb3vmjxy7wb"))

(define rust-shlex-1.3.0
  (crate-source "shlex" "1.3.0"
                "0r1y6bv26c1scpxvhg2cabimrmwgbp4p3wy6syj9n0c4s3q2znhg"))

(define rust-sigchld-0.2.4
  (crate-source "sigchld" "0.2.4"
                "1cdd7gwb27gd2wnw68gq4b798p1k6ybxz0zwfq0yfm61sgg6w427"))

(define rust-signal-hook-0.3.17
  (crate-source "signal-hook" "0.3.17"
                "0098nsah04spqf3n8niirmfym4wsdgjl57c78kmzijlq8xymh8c6"))

(define rust-signal-hook-0.3.18
  (crate-source "signal-hook" "0.3.18"
                "1qnnbq4g2vixfmlv28i1whkr0hikrf1bsc4xjy2aasj2yina30fq"))

(define rust-signal-hook-0.4.1
  (crate-source "signal-hook" "0.4.1"
                "0lm9lcgprm5plrqdp6jpn14n04f78pw7kph8z1k58yy30cbd0dra"))

(define rust-signal-hook-0.4.3
  (crate-source "signal-hook" "0.4.3"
                "13pv6n4sacdh8dr8i9s5gi0ahp62xqk9bkkxlbsgk7sglyfp0mrv"))

(define rust-signal-hook-mio-0.2.4
  (crate-source "signal-hook-mio" "0.2.4"
                "1k8pl9aafiadr4czsg8zal9b4jdk6kq5985p90i19jc5sh31mnrl"))

(define rust-signal-hook-mio-0.2.5
  (crate-source "signal-hook-mio" "0.2.5"
                "1k20rr76ngvmzr6kskkl7dv8iyb84cbydpjbjk3mpcj0lykijnmp"))

(define rust-signal-hook-registry-1.4.2
  (crate-source "signal-hook-registry" "1.4.2"
                "1cb5akgq8ajnd5spyn587srvs4n26ryq0p78nswffwhv46sf1sd9"))

(define rust-signal-hook-registry-1.4.5
  (crate-source "signal-hook-registry" "1.4.5"
                "042lkqrpnlrgvrrcirgigxyp1zk70d8v0fsr5w7a18k3bw2vh0wj"))

(define rust-signal-hook-registry-1.4.7
  (crate-source "signal-hook-registry" "1.4.7"
                "1bgdimrfqcldbplryknv87gywcdj9v29l3nwqbybs5p6p2ca0r3n"))

(define rust-signal-hook-registry-1.4.8
  (crate-source "signal-hook-registry" "1.4.8"
                "06vc7pmnki6lmxar3z31gkyg9cw7py5x9g7px70gy2hil75nkny4"))

(define rust-signal-hook-tokio-0.4.0
  (crate-source "signal-hook-tokio" "0.4.0"
                "1w4c6wnjvjl3d7j00kawzc49g1xp12kx0a8g4w1012l9m0sy84z5"))

(define rust-signature-1.6.4
  (crate-source "signature" "1.6.4"
                "0z3xg405pg827g6hfdprnszsdqkkbrsfx7f1dl04nv9g7cxks8vl"))

(define rust-signature-2.2.0
  (crate-source "signature" "2.2.0"
                "1pi9hd5vqfr3q3k49k37z06p7gs5si0in32qia4mmr1dancr6m3p"))

(define rust-signature-3.0.0-rc.6
  (crate-source "signature" "3.0.0-rc.6"
                "13b0svmg0af0imrkhlf34app5k6fnjaxjaq5dyhxzxygdjcrcyjr"))

(define rust-sigstore-0.13.0
  (crate-source "sigstore" "0.13.0"
                "0f7ycl0rsqja787g4k3mr5iknv4anrrl7xwhkv4bsca30n3agfsj"
                #:snippet '(delete-file-recursively "examples")))

(define rust-sigstore-bundle-0.6.3
  (crate-source "sigstore-bundle" "0.6.3"
                "0c3zd7378y1qgxh2yzyqq4q90wq110rlsbzzign7ppmk4c67yx4p"))

(define rust-sigstore-crypto-0.6.3
  (crate-source "sigstore-crypto" "0.6.3"
                "1qx8sw4ax6rnz7gn0x03d99drhb8sca6zvh5gx11ys0nchvg37gd"))

(define rust-sigstore-fulcio-0.6.3
  (crate-source "sigstore-fulcio" "0.6.3"
                "0kz2926whc87blc8b60k51yydvyxz3k7sf9qsjqw31c5kkna3pzb"))

(define rust-sigstore-merkle-0.6.3
  (crate-source "sigstore-merkle" "0.6.3"
                "1qnjfvxba7g7n37jl5h7zzvp3sap3p849qhwx809waxsvbwx010y"))

(define rust-sigstore-oidc-0.6.3
  (crate-source "sigstore-oidc" "0.6.3"
                "19zzvrgf2lbismj93jk91llrj10j57im130534y5iv5jn1dla4ag"))

(define rust-sigstore-protobuf-specs-0.5.0
  (crate-source "sigstore_protobuf_specs" "0.5.0"
                "0z7749xp8rimn6hrkfdqq23cfxnw7p5hjz7jmf3gd6jkddx7m0ml"))

(define rust-sigstore-protobuf-specs-derive-0.0.1
  (crate-source "sigstore-protobuf-specs-derive" "0.0.1"
                "0dbafwna6glv3akfj93np7qi3g4w2gb6jykxn9xky2bly80s9fl0"))

(define rust-sigstore-rekor-0.6.3
  (crate-source "sigstore-rekor" "0.6.3"
                "162cpz3hwvmifi6vkwdz37qi2pa2blzii5dhl807fhg2lr4v7xvv"))

(define rust-sigstore-sign-0.6.3
  (crate-source "sigstore-sign" "0.6.3"
                "0sl6c6l1gifahcza1l59aqbi8lz8jcdj0v9b68rk0pfy9l34vv8n"))

(define rust-sigstore-trust-root-0.6.3
  (crate-source "sigstore-trust-root" "0.6.3"
                "175yq5hgrwrl24w53hzvh8jfny1h45020zkgvzzzllijh6j651zf"))

(define rust-sigstore-tsa-0.6.3
  (crate-source "sigstore-tsa" "0.6.3"
                "1spc9hnh21z0z4kzv4i7giazwyr8qblxjs2anz3n4a7fw6fzsm03"))

(define rust-sigstore-types-0.6.3
  (crate-source "sigstore-types" "0.6.3"
                "0qdnfrazv6qcg2zr5agn9dmx8vz01nmm9gh3ha24iblxi39a0qgz"))

(define rust-sigstore-verification-0.2.1
  (crate-source "sigstore-verification" "0.2.1"
                "1kf4dm55awfrllbzhx3lmhbv4xx8grav3i9mcrxl36dw89cyw970"))

(define rust-sigstore-verify-0.6.3
  (crate-source "sigstore-verify" "0.6.3"
                "1jscyf5gr9m0g76rkzsf95a1k7znzsgasdy0v2wlyczxi9h1sxbd"
                #:snippet '(delete-file-recursively "test_data")))

(define rust-simd-adler32-0.3.7
  (crate-source "simd-adler32" "0.3.7"
                "1zkq40c3iajcnr5936gjp9jjh1lpzhy44p3dq3fiw75iwr1w2vfn"))

(define rust-simd-adler32-0.3.8
  (crate-source "simd-adler32" "0.3.8"
                "18lx2gdgislabbvlgw5q3j5ssrr77v8kmkrxaanp3liimp2sc873"))

(define rust-simd-helpers-0.1.0
  (crate-source "simd_helpers" "0.1.0"
                "19idqicn9k4vhd04ifh2ff41wvna79zphdf2c81rlmpc7f3hz2cm"))

(define rust-simd-json-0.17.0
  (crate-source "simd-json" "0.17.0"
                "1qv43zq42p3qy08vy22nffkgcxmk3b422qyv900a4aqd65pi4ma2"))

(define rust-simdutf8-0.1.5
  (crate-source "simdutf8" "0.1.5"
                "0vmpf7xaa0dnaikib5jlx6y4dxd3hxqz6l830qb079g7wcsgxag3"))

(define rust-similar-2.6.0
  (crate-source "similar" "2.6.0"
                "0vk89dx2mmjp81pmszsa1s3mpzvbiy4krvfbq3s3mc3k27wd9q8x"))

(define rust-similar-2.7.0
  (crate-source "similar" "2.7.0"
                "1aidids7ymfr96s70232s6962v5g9l4zwhkvcjp4c5hlb6b5vfxv"))

(define rust-similar-asserts-1.7.0
  (crate-source "similar-asserts" "1.7.0"
                "16pb45hmcl5hx3xc4bb48gzhr8q35zc2p8j7i1836zl15jb43d5m"))

(define rust-simple-spawn-blocking-1.1.0
  (crate-source "simple_spawn_blocking" "1.1.0"
                "1hm9dzbk8iv6j91cmwdmcl5c64kahl69prf0ypaak2l2hfvb1h2m"))

(define rust-simplecss-0.2.2
  (crate-source "simplecss" "0.2.2"
                "0v0kid7b2602kcka2x2xs9wwfjf8lnvpgpl8x287qg4wra1ni73s"))

(define rust-simplelog-0.12.2
  (crate-source "simplelog" "0.12.2"
                "1h59cp84gwdmbxiljq6qmqq1x3lv9ikc1gb32f5ya7pgzbdpl98n"))

(define rust-siphasher-0.2.3
  (crate-source "siphasher" "0.2.3"
                "1b53m53l24lyhr505lwqzrpjyq5qfnic71mynrcfvm43rybf938b"))

(define rust-siphasher-0.3.11
  (crate-source "siphasher" "0.3.11"
                "03axamhmwsrmh0psdw3gf7c0zc4fyl5yjxfifz9qfka6yhkqid9q"))

(define rust-siphasher-1.0.1
  (crate-source "siphasher" "1.0.1"
                "17f35782ma3fn6sh21c027kjmd227xyrx06ffi8gw4xzv9yry6an"))

(define rust-siphasher-1.0.2
  (crate-source "siphasher" "1.0.2"
                "13k7cfbpcm8qgj9p2n8dwg9skv9s0hxk5my30j5chy1p4l78bamj"))

(define rust-sized-chunks-0.6.5
  (crate-source "sized-chunks" "0.6.5"
                "07ix5fsdnpf2xsb0k5rbiwlmsicm2237fcx7blirp9p7pljr5mhn"))

(define rust-slab-0.4.11
  (crate-source "slab" "0.4.11"
                "12bm4s88rblq02jjbi1dw31984w61y2ldn13ifk5gsqgy97f8aks"))

(define rust-slab-0.4.12
  (crate-source "slab" "0.4.12"
                "1xcwik6s6zbd3lf51kkrcicdq2j4c1fw0yjdai2apy9467i0sy8c"))

(define rust-slab-0.4.9
  (crate-source "slab" "0.4.9"
                "0rxvsgir0qw5lkycrqgb1cxsvxzjv9bmx73bk5y42svnzfba94lg"))

(define rust-slotmap-1.1.1
  (crate-source "slotmap" "1.1.1"
                "0f20xf53zaysx9ydzkwwqm6hsjyb8lj2j6amhg57iln3jcy8rmdx"))

(define rust-slug-0.1.6
  (crate-source "slug" "0.1.6"
                "0977cyp88xrwbpmqwzafkvv8vm9i0gdb5zjskb6f6pg45vvq0al8"))

(define rust-sluice-0.5.5
  (crate-source "sluice" "0.5.5"
                "1d9ywr5039ibgaby8sc72f8fs5lpp8j5y6p3npya4jplxz000x3d"))

(define rust-smallstr-0.3.1
  (crate-source "smallstr" "0.3.1"
                "0fzzn4bp5bxwqakjq1zbvb5dfy7xcbsjwap83wjlrw34wyqpf846"))

(define rust-smallvec-1.13.2
  (crate-source "smallvec" "1.13.2"
                "0rsw5samawl3wsw6glrsb127rx6sh89a8wyikicw6dkdcjd1lpiw"))

(define rust-smallvec-1.14.0
  (crate-source "smallvec" "1.14.0"
                "1z8wpr53x6jisklqhkkvkgyi8s5cn69h2d2alhqfxahzxwiq7kvz"))

(define rust-smallvec-1.15.1
  (crate-source "smallvec" "1.15.1"
                "00xxdxxpgyq5vjnpljvkmy99xij5rxgh913ii1v16kzynnivgcb7"))

(define rust-smartstring-1.0.1
  (crate-source "smartstring" "1.0.1"
                "0agf4x0jz79r30aqibyfjm1h9hrjdh0harcqcvb2vapv7rijrdrz"))

(define rust-smawk-0.3.2
  (crate-source "smawk" "0.3.2"
                "0344z1la39incggwn6nl45k8cbw2x10mr5j0qz85cdz9np0qihxp"))

(define rust-snafu-0.8.9
  (crate-source "snafu" "0.8.9"
                "18p1y5qxwjn5j902wqsdr75n17b29lxpdipa0p7a3wybxbsb713f"))

(define rust-snafu-derive-0.8.9
  (crate-source "snafu-derive" "0.8.9"
                "0lg4s58jzx6w48ig4qp8jasrrs886pifqqd58k5b2jzlvd3pgjf1"))

(define rust-snap-1.1.1
  (crate-source "snap" "1.1.1"
                "0fxw80m831l76a5zxcwmz2aq7mcwc1pp345pnljl4cv1kbxnfsqv"))

(define rust-snmalloc-rs-0.3.8
  (crate-source "snmalloc-rs" "0.3.8"
                "0jp747vc68cin4iym59rwjyw68ss1ba5kh7flbca9pwz119p2cgb"))

(define rust-snmalloc-sys-0.3.8
  ;; TODO: Unbundle snmalloc.
  (crate-source "snmalloc-sys" "0.3.8"
                "1sjrwpk9x2343l5kdvfhpxp23rgjj6qnqinadk1ppdrbsd9ylpq6"))

(define rust-socket2-0.5.10
  (crate-source "socket2" "0.5.10"
                "0y067ki5q946w91xlz2sb175pnfazizva6fi3kfp639mxnmpc8z2"))

(define rust-socket2-0.5.7
  (crate-source "socket2" "0.5.7"
                "070r941wbq76xpy039an4pyiy3rfj7mp7pvibf1rcri9njq5wc6f"))

(define rust-socket2-0.6.0
  (crate-source "socket2" "0.6.0"
                "01qqdzfnr0bvdwq6wl56c9c4m2cvbxn43dfpcv8gjx208sph8d93"))

(define rust-socket2-0.6.1
  (crate-source "socket2" "0.6.1"
                "109qn0kjhqi5zds84qyqi5wn72g8azjhmf4b04fkgkrkd48rw4hp"))

(define rust-socket2-0.6.2
  (crate-source "socket2" "0.6.2"
                "1q073zkvz96h216mfz6niqk2kjqrgqv2va6zj34qh84zv4xamx46"))

(define rust-socket2-0.6.3
  (crate-source "socket2" "0.6.3"
                "0gkjjcyn69hqhhlh5kl8byk5m0d7hyrp2aqwzbs3d33q208nwxis"))

(define rust-soketto-0.8.1
  (crate-source "soketto" "0.8.1"
                "088phi0892rx9xjfakgvzlhgsls7zgvpspcgc24cnq6i57q9v19f"))

(define rust-sonic-number-0.1.1
  (crate-source "sonic-number" "0.1.1"
                "1fjzxdzp3dr889mn2s3x5a4cyb2xqgy32rny3b7lkbdb715kcqan"))

(define rust-sonic-rs-0.5.7
  (crate-source "sonic-rs" "0.5.7"
                "1ngfy8ia3v37m5fm9l24d8n89im5kcpb10d42ipzm92jckrkjsz1"))

(define rust-sonic-simd-0.1.3
  (crate-source "sonic-simd" "0.1.3"
                "1k7qsd6b28k7n8i3jwrmyqj31sv1jd64pxwchwckjqikiiql9yg9"))

(define rust-spdx-0.10.9
  (crate-source "spdx" "0.10.9"
                "18qgak6ng0g60q30xy48l52i9dn5pm3fqldplxib7bmg1f47xqf3"))

(define rust-spdx-0.12.0
  (crate-source "spdx" "0.12.0"
                "0fpjn8np6f90g9l9x52cvhx3ir23g9bf1mp4vnwmihgzxz08gks1"))

(define rust-spin-0.10.0
  (crate-source "spin" "0.10.0"
                "14g5sdsjf4wk2ys5dq8ivkq4rz57gphab2gcdzar5hnrk35lrznm"))

(define rust-spin-0.5.2
  (crate-source "spin" "0.5.2"
                "0b84m6dbzrwf2kxylnw82d3dr8w06av7rfkr8s85fb5f43rwyqvf"))

(define rust-spin-0.9.8
  (crate-source "spin" "0.9.8"
                "0rvam5r0p3a6qhc18scqpvpgb3ckzyqxpgdfyjnghh8ja7byi039"))

(define rust-spki-0.6.0
  (crate-source "spki" "0.6.0"
                "0ar1ldkl7svp8l3gfw2hyiiph7n2nqynjnjgdv1pscvsmjxh5kv7"
                #:snippet '(delete-file-recursively "tests")))

(define rust-spki-0.7.3
  (crate-source "spki" "0.7.3"
                "17fj8k5fmx4w9mp27l970clrh5qa7r5sjdvbsln987xhb34dc7nr"
                #:snippet '(delete-file-recursively "tests")))

(define rust-spki-0.8.0-rc.4
  (crate-source "spki" "0.8.0-rc.4"
                "105a9nac2gaas5gljjnxqxl2nmz1800l8d7cg0cnkl2fyf4gzblb"
                #:snippet '(delete-file-recursively "tests")))

(define rust-ssh-cipher-0.2.0
  (crate-source "ssh-cipher" "0.2.0"
                "0kvq113x9fcy2jcxp00xk472zxm8d9zxxz2vyqx3rlzh88ki7b6a"))

(define rust-ssh-encoding-0.2.0
  (crate-source "ssh-encoding" "0.2.0"
                "05aavlhk68vm60vbw8lcgx1p5wry367ck8niij7af221xywl54pb"))

(define rust-ssri-9.2.0
  (crate-source "ssri" "9.2.0"
                "10lhj4z53v2mz0dk4wv2njf9zmzhbfdlw347835knsf95cy2nyns"))

(define rust-stable-deref-trait-1.2.0
  (crate-source "stable_deref_trait" "1.2.0"
                "1lxjr8q2n534b2lhkxd6l6wcddzjvnksi58zv11f9y0jjmr15wd8"))

(define rust-stable-deref-trait-1.2.1
  (crate-source "stable_deref_trait" "1.2.1"
                "15h5h73ppqyhdhx6ywxfj88azmrpml9gl6zp3pwy2malqa6vxqkc"))

(define rust-stacker-0.1.23
  (crate-source "stacker" "0.1.23"
                "04y0f6yfvz8rky3b3rx2mssf6ij35bf7c88fs48r8l4xc0ilmmq8"))

(define rust-static-assertions-1.1.0
  (crate-source "static_assertions" "1.1.0"
                "0gsl6xmw10gvn3zs1rv99laj5ig7ylffnh71f9l34js4nr4r7sx2"))

(define rust-statrs-0.18.0
  (crate-source "statrs" "0.18.0"
                "0pikgp74gg9a3jp2hhh5z6wdfjn96gdkahw7n1kff4k5ik1ffgra"))

(define rust-steel-core-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-derive-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-doc-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-gen-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-imbl-7.1.0
  (crate-source "steel-imbl" "7.1.0"
                "07fif1skvjihwfqi4j74bl8bjk3jqr0hfb19pqzgcx4iaswkipzr"))

(define rust-steel-parser-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-quickscope-0.3.2.0d51199
  package:rust-steel-for-any)

(define rust-steel-rc-0.8.2.0d51199
  package:rust-steel-for-any)

(define rust-str-indices-0.4.4
  (crate-source "str_indices" "0.4.4"
                "1rj7xrvv5m97qiqwqk1sqxazyggrw7h8kbb6vc438s08akn8k26h"))

(define rust-streaming-iterator-0.1.9
  (crate-source "streaming-iterator" "0.1.9"
                "0845zdv8qb7zwqzglpqc0830i43xh3fb6vqms155wz85qfvk28ib"))

(define rust-strict-0.2.0
  (crate-source "strict" "0.2.0"
                "01j0h28xzg07kd1km5m0wz88asp6hwh45n8q8bdkjymqlpz4897l"))

(define rust-strict-num-0.1.1
  (crate-source "strict-num" "0.1.1"
                "0cb7l1vhb8zj90mzm8avlk815k40sql9515s865rqdrdfavvldv6"))

(define rust-string-pipeline-0.13.0
  (crate-source "string_pipeline" "0.13.0"
                "1bgz9izsc7h5qw54164s222r5887yxfx4mcn9bx7s5q7d5md5kgd"))

(define rust-strsim-0.11.1
  (crate-source "strsim" "0.11.1"
                "0kzvqlw8hxqb7y598w1s0hxlnmi84sg5vsipp3yg5na5d1rvba3x"))

(define rust-strum-0.26.3
  (crate-source "strum" "0.26.3"
                "01lgl6jvrf4j28v5kmx9bp480ygf1nhvac8b4p7rcj9hxw50zv4g"))

(define rust-strum-0.27.2
  (crate-source "strum" "0.27.2"
                "1ksb9jssw4bg9kmv9nlgp2jqa4vnsa3y4q9zkppvl952q7vdc8xg"))

(define rust-strum-0.28.0
  (crate-source "strum" "0.28.0"
                "1ggr0if083c1mz9w33hkdjsp0iqk2fz9n49bvb73knwihydxwa4n"))

(define rust-strum-macros-0.26.4
  (crate-source "strum_macros" "0.26.4"
                "1gl1wmq24b8md527cpyd5bw9rkbqldd7k1h38kf5ajd2ln2ywssc"))

(define rust-strum-macros-0.27.1
  (crate-source "strum_macros" "0.27.1"
                "1s7x07nkrgjfvxrvcdjw6qanad4c55yjnd32bph9q3xgpid8qyn7"))

(define rust-strum-macros-0.27.2
  (crate-source "strum_macros" "0.27.2"
                "19xwikxma0yi70fxkcy1yxcv0ica8gf3jnh5gj936jza8lwcx5bn"))

(define rust-strum-macros-0.28.0
  (crate-source "strum_macros" "0.28.0"
                "0r7n6v5b3x85m52isyc8wq78irmr22g0hmj1xn3pbq8f4yhfx1db"))

(define rust-subtle-2.6.1
  (crate-source "subtle" "2.6.1"
                "14ijxaymghbl1p0wql9cib5zlwiina7kall6w7g89csprkgbvhhk"))

(define rust-superslice-1.0.0
  (crate-source "superslice" "1.0.0"
                "07z84bqs2kncgchrv1pafwlsqzbjm3ckw7nq5z44d2mx9pcww5mb"))

(define rust-supports-color-3.0.2
  (crate-source "supports-color" "3.0.2"
                "1mk7r2j6l7zmqk3pg7av0l6viq413lmk1vz4bjnf9lnq5liwfky6"))

(define rust-supports-hyperlinks-3.1.0
  (crate-source "supports-hyperlinks" "3.1.0"
                "12r8d8ckdx78rhdsavh08gg4210i3bmcn2prm7k2s5b37knl8kw0"))

(define rust-supports-hyperlinks-3.2.0
  (crate-source "supports-hyperlinks" "3.2.0"
                "14byz5m3mcfz8jcg3vd639sp5qvd6svs05di40qvik0i7d9bd5p3"))

(define rust-supports-unicode-3.0.0
  (crate-source "supports-unicode" "3.0.0"
                "1qpc344453x3ai4k9iygxnbk6lr2nw5jflj8ns5q3dbcmwq1lh5p"))

(define rust-svg-0.18.0
  (crate-source "svg" "0.18.0"
                "18y4ycygzbindx1kqdq8wgm8sm4i3i8g4jwbxrmlzh33s6fdmbwl"))

(define rust-svgfilters-0.4.0
  (crate-source "svgfilters" "0.4.0"
                "1kjbl0khhq548ciw2lnmkk3w2q6ncda6yzgkg7qjvp2zq7mvr6k3"))

(define rust-svgtypes-0.10.0
  (crate-source "svgtypes" "0.10.0"
                "0r97kic0l9zdylkz5fwzx6y2yjf5yfs7jwlhkibsc7fgrpnsrzwq"))

(define rust-svgtypes-0.16.1
  (crate-source "svgtypes" "0.16.1"
                "0gdw5a7znyv5sh4a575ddlhkvnvf45dd5grvkflsy78knf85fnv9"))

(define rust-svgtypes-0.9.0
  (crate-source "svgtypes" "0.9.0"
                "0d4pn6c218y1lq4w42by80a3paqvq4mchsjzzv61hnvs830jkvn9"))

(define rust-syn-1.0.109
  (crate-source "syn" "1.0.109"
                "0ds2if4600bd59wsv7jjgfkayfzy3hnazs394kz6zdkmna8l3dkj"))

(define rust-syn-2.0.106
  (crate-source "syn" "2.0.106"
                "19mddxp1ia00hfdzimygqmr1jqdvyl86k48427bkci4d08wc9rzd"))

(define rust-syn-2.0.111
  (crate-source "syn" "2.0.111"
                "11rf9l6435w525vhqmnngcnwsly7x4xx369fmaqvswdbjjicj31r"))

(define rust-syn-2.0.114
  (crate-source "syn" "2.0.114"
                "0akw62dizhyrkf3ym1jsys0gy1nphzgv0y8qkgpi6c1s4vghglfl"))

(define rust-syn-2.0.115
  (crate-source "syn" "2.0.115"
                "04iw4irs1kp4lcs0rl6zmkg8kg2x5lkc8wj9lqzi2a5c439lwqbf"))

(define rust-syn-2.0.116
  (crate-source "syn" "2.0.116"
                "1jv9pk48qmhn6yrdfl3lngy5i74wg7gcx13gfhvm4s8q0p3j9x1x"))

(define rust-syn-2.0.117
  (crate-source "syn" "2.0.117"
                "16cv7c0wbn8amxc54n4w15kxlx5ypdmla8s0gxr2l7bv7s0bhrg6"))

(define rust-syn-2.0.79
  (crate-source "syn" "2.0.79"
                "147mk4sgigmvsb9l8qzj199ygf0fgb0bphwdsghn8205pz82q4w9"))

(define rust-syn-2.0.96
  (crate-source "syn" "2.0.96"
                "102wk3cgawimi3i0q3r3xw3i858zkyingg6y7gsxfy733amsvl6m"))

(define rust-sync-wrapper-0.1.2
  (crate-source "sync_wrapper" "0.1.2"
                "0q01lyj0gr9a93n10nxsn8lwbzq97jqd6b768x17c8f7v7gccir0"))

(define rust-sync-wrapper-1.0.2
  (crate-source "sync_wrapper" "1.0.2"
                "0qvjyasd6w18mjg5xlaq5jgy84jsjfsvmnn12c13gypxbv75dwhb"))

(define rust-synstructure-0.12.6
  (crate-source "synstructure" "0.12.6"
                "03r1lydbf3japnlpc4wka7y90pmz1i0danaj3f9a7b431akdlszk"))

(define rust-synstructure-0.13.2
  (crate-source "synstructure" "0.13.2"
                "1lh9lx3r3jb18f8sbj29am5hm9jymvbwh6jb1izsnnxgvgrp12kj"))

(define rust-syntect-5.3.0
  ;; TODO REVIEW: Check bundled sources.
  ;; (@ (gnu packages rust-sources) rust-syntect-5.3) cannot be cross-compiled
  (crate-source "syntect" "5.3.0"
                "09f9j0hlsz5zmc0fkjdp64sjnyzcvp86pvxfk51p19cmbp04asv5"))

(define rust-sys-info-0.9.1
  (crate-source "sys-info" "0.9.1"
                "0b759814ng0cj5a1iiqqjgrzfg9vqlpkbp6z3l76mycbp850sfhb"))

(define rust-sys-traits-0.1.24
  (crate-source "sys_traits" "0.1.24"
                "0xdv7jpdyq4yy342nqqqgx63n0lxr52si389gb7c34iq48fz642l"))

(define rust-sys-traits-macros-0.1.0
  (crate-source "sys_traits_macros" "0.1.0"
                "0zk5j9366id5rn1cz5b0db1zwcw981dwsg68wn7czaq2fh9247qq"))

(define rust-sysctl-0.5.5
  (crate-source "sysctl" "0.5.5"
                "1sly34bm4w2vcfqgn7f6255pxwa2wa4vkzdrz2x0drgyy32xszgc"))

(define rust-sysinfo-0.32.0
  (crate-source "sysinfo" "0.32.0"
                "14c7917ak6grqzbzs1klbhjms70xy3iy9jn48rn68r3x9wzsxdg3"))

(define rust-sysinfo-0.37.2
  (crate-source "sysinfo" "0.37.2"
                "07xizvikp5j2f6jky0j4vlaxp21djznzja1m0z70f77xmxf7sq0n"))

(define rust-sysinfo-0.38.0
  (crate-source "sysinfo" "0.38.0"
                "1nlli812x0dfyk13x74rvg418fj7fjxlsairaxb9l9gy39dhr17y"))

(define rust-system-configuration-0.6.1
  (crate-source "system-configuration" "0.6.1"
                "0sxslml567zm0v8g732314vd2gk9sd3k4xj22xk6p64xir29v1rw"))

(define rust-system-configuration-0.7.0
  (crate-source "system-configuration" "0.7.0"
                "12rwilylzc625qnxl30h5kf8wj5ka61zjrwpmb034cd0mc6ksgx1"))

(define rust-system-configuration-sys-0.6.0
  (crate-source "system-configuration-sys" "0.6.0"
                "1i5sqrmgy58l4704hibjbl36hclddglh73fb3wx95jnmrq81n7cf"))

(define rust-tabled-0.20.0
  (crate-source "tabled" "0.20.0"
                "0zawf8zg5frprmqjygldggn8zj4cyw0b7qbilw2hhdndzghjx6p3"))

(define rust-tabled-derive-0.11.0
  (crate-source "tabled_derive" "0.11.0"
                "0ii8l0l6fi8sbxrnir5mv91jbmzgbvqn5z8z4gwz3kx67jqx398f"))

(define rust-tabwriter-1.4.1
  (crate-source "tabwriter" "1.4.1"
                "0ch4823i90iw35an0g000f3ii8cs8dkv5gnbddzgyzf81qpizsgw"))

(define rust-tagu-0.1.6
  (crate-source "tagu" "0.1.6"
                "0sjpvqv29bpnf4lzmydwl2y71s5nw5p6jgfa3z99xfhgs836pnzd"))

(define rust-tap-1.0.1
  (crate-source "tap" "1.0.1"
                "0sc3gl4nldqpvyhqi3bbd0l9k7fngrcl4zs47n314nqqk4bpx4sm"))

(define rust-taplo-0.14.0
  (crate-source "taplo" "0.14.0"
                "1cx5hgkv51n69ja04l4j9mdc0a7g5gb1xjhi9w3r6m0sxw7aa8f2"))

(define rust-tar-0.4.44
  (crate-source "tar" "0.4.44"
                "0yk69a8j9xv51mdcy0853jai5zh1pd9yn456q4cpmj0js9w3i1hx"))

(define rust-tar-0.4.45
  (crate-source "tar" "0.4.45"
                "0wq90hif25348zrvmk88q01g8aj8v8pla7f1vxgsf7x2frj2ls92"))

(define rust-target-lexicon-0.13.3
  (crate-source "target-lexicon" "0.13.3"
                "0355pbycq0cj29h1rp176l57qnfwmygv7hwzchs7iq15gibn4zyz"))

(define rust-target-lexicon-0.13.4
  (crate-source "target-lexicon" "0.13.4"
                "1fnh3md1p3bsxviyydvg9qk5q9i9x5a5s5f7ygi6f84ahpmhgpdi"))

(define rust-target-lexicon-0.13.5
  (crate-source "target-lexicon" "0.13.5"
                "1jm6lmf9hsn7ri2d6v9gg6fy24lylhskh6pbxh71f82wdxd97dmd"))

(define rust-television-nucleo-0.5.0
  (crate-source "television-nucleo" "0.5.0"
                "09bvkmrhm5filh4dvk8ljw5ccl31gxgk06zhwihzmwvcvlinm0i3"))

(define rust-television-nucleo-matcher-0.3.1
  (crate-source "television-nucleo-matcher" "0.3.1"
                "06sanib3ywwid8jrsvc7y8x8nljv50xa5qpbq2yq9ak6i15bbx75"))

(define rust-temp-env-0.3.6
  (crate-source "temp-env" "0.3.6"
                "0l7hpkd0nhiy4w70j9xbygl1vjr9ipcfxii164n40iwg0ralhdwn"))

(define rust-tempfile-3.13.0
  (crate-source "tempfile" "3.13.0"
                "0nyagmbd4v5g6nzfydiihcn6l9j1w9bxgzyca5lyzgnhcbyckwph"))

(define rust-tempfile-3.15.0
  (crate-source "tempfile" "3.15.0"
                "016pmkbwn3shas44gcwq1kc9lajalb90qafhiip5fvv8h6f5b2ls"))

(define rust-tempfile-3.20.0
  (crate-source "tempfile" "3.20.0"
                "18fnp7mjckd9c9ldlb2zhp1hd4467y2hpvx9l50j97rlhlwlx9p8"))

(define rust-tempfile-3.23.0
  (crate-source "tempfile" "3.23.0"
                "05igl2gml6z6i2va1bv49f9f1wb3f752c2i63lvlb9s2vxxwfc9d"))

(define rust-tempfile-3.24.0
  (crate-source "tempfile" "3.24.0"
                "171fz3h6rj676miq15fyv1hnv69p426mlp8489bwa1b3xg3sjpb5"))

(define rust-tempfile-3.25.0
  (crate-source "tempfile" "3.25.0"
                "1wg5jnzbgpb1wmw396v31f0c70dvj5mpik7rk7fzdccmghgpjdh1"))

(define rust-tempfile-3.26.0
  (crate-source "tempfile" "3.26.0"
                "182lfcv9d5w9349i0rjlgn4431k2m3yqfn9ls84p9d3ifxv2r9w2"))

(define rust-tempfile-3.27.0
  (crate-source "tempfile" "3.27.0"
                "1gblhnyfjsbg9wjg194n89wrzah7jy3yzgnyzhp56f3v9jd7wj9j"))

(define rust-tera-1.20.1
  (crate-source "tera" "1.20.1"
                "08k743nwb2mykpbwnipa1k3v8b1igg39pmdc7ggk4b8z5354n078"))

(define rust-termcolor-1.4.1
  (crate-source "termcolor" "1.4.1"
                "0mappjh3fj3p2nmrg4y7qv94rchwi9mzmgmfflr8p2awdj7lyy86"))

(define rust-termimad-0.31.3
  (crate-source "termimad" "0.31.3"
                "1dnbqanrhahx6vy94h74vvpqy7ri2cy0vdvnagr9g74kqk1dj0bk"))

(define rust-termina-0.1.1
  (crate-source "termina" "0.1.1"
                "1ksyl1srq6b17s5g283ssp9qxm5l972y18ijv63g917yg6j4i6kb"))

(define rust-terminal-size-0.4.2
  (crate-source "terminal_size" "0.4.2"
                "1vdm5xhzn7sqcsr762vmnavkhid3hs8w8qjyh9iwrr1990f4iij5"))

(define rust-terminal-size-0.4.3
  (crate-source "terminal_size" "0.4.3"
                "1l7cicmz49c0cyskfp5a389rsai649xi7y032v73475ikjbwpf30"))

(define rust-terminfo-0.9.0
  (crate-source "terminfo" "0.9.0"
                "0qp6rrzkxcg08vjzsim2bw7mid3vi29mizrg70dzbycj0q7q3snl"
                #:snippet '(delete-file-recursively "tests")))

(define rust-termini-1.0.0
  (crate-source "termini" "1.0.0"
                "0n8dvbwkp2k673xqwivb01iqg5ir91zgpwhwngpcb2yrgpc43m1a"))

(define rust-termion-4.0.6
  (crate-source "termion" "4.0.6"
                "1jsy8zakr7gjy4wddb1m1hrsfkgg2wjxh121y81gbw08mslkhhgl"))

(define rust-termios-0.3.3
  (crate-source "termios" "0.3.3"
                "0sxcs0g00538jqh5xbdqakkzijadr8nj7zmip0c7jz3k83vmn721"))

(define rust-termtree-0.5.1
  (crate-source "termtree" "0.5.1"
                "10s610ax6nb70yi7xfmwcb6d3wi9sj5isd0m63gy2pizr2zgwl4g"))

(define rust-termwiz-0.23.3
  (crate-source "termwiz" "0.23.3"
                "1xzq6l7rx285ax57dz8gdh44kp1790x0knvfynmimgfc89rb6xj6"
                #:snippet '(for-each delete-file '("data/wezterm" "data/xterm-256color"))))

(define rust-test-case-3.3.1
  (crate-source "test-case" "3.3.1"
                "1a380yzm6787737cw7s09jqmkn9035hghahradl2ikdg2gfm09gb"))

(define rust-test-case-core-3.3.1
  (crate-source "test-case-core" "3.3.1"
                "0krqi0gbi1yyycigyjlak63r8h1n0vms7mg3kckqwlfd87c7zjxd"))

(define rust-test-case-macros-3.3.1
  (crate-source "test-case-macros" "3.3.1"
                "1yvgky3qax73bic6m368q04xc955p4a91mddd6b5fk7d04mfg2aw"))

(define rust-test-log-0.2.18
  (crate-source "test-log" "0.2.18"
                "0yxywma018rfr4mb409b1yz4ppg8ir9rg87bd08vx81fb25bjcqy"))

(define rust-test-log-0.2.19
  (crate-source "test-log" "0.2.19"
                "1m149b9hkr2a0kybam120ih2q0p7vnsc94clfvj3jan9f70kmm9p"))

(define rust-test-log-macros-0.2.18
  (crate-source "test-log-macros" "0.2.18"
                "0djzwzwqnalwf00r81lv0yv71s4sqwmx7y7fn40pc3ck552kf6s5"))

(define rust-test-log-macros-0.2.19
  (crate-source "test-log-macros" "0.2.19"
                "0fvq379zv4iya0jp9blg7ran7kxck17nxdla8l0m873qs2gj0ddy"))

(define rust-testing-table-0.3.0
  (crate-source "testing_table" "0.3.0"
                "1k0l036hgxmvjzr8ngc57ngkhnza3p9xh6cyc5jlz8lmk7iam38g"))

(define rust-text-size-1.1.1
  (crate-source "text-size" "1.1.1"
                "0cwjbkl7w3xc8mnkhg1nwij6p5y2qkcfldgss8ddnawvhf3s32pi"))

(define rust-text-stub-library-0.9.0
  (crate-source "text-stub-library" "0.9.0"
                "10nqmjymvy137qvpxmj8l9kq8zmrkjqa00ylblmndhl0ks9p1074"))

(define rust-text-trees-0.1.2
  (crate-source "text_trees" "0.1.2"
                "1kyh0vf885cwchhvxbdxz103k4vp6svvq94lbsfcbzq75ymsg7j1"))

(define rust-textwrap-0.16.2
  (crate-source "textwrap" "0.16.2"
                "0mrhd8q0dnh5hwbwhiv89c6i41yzmhw4clwa592rrp24b9hlfdf1"))

(define rust-thin-vec-0.2.14
  (crate-source "thin-vec" "0.2.14"
                "0zbi73v2in3ay5h1q17gw8y09z5vmf3zqscx5xwsq5c4656pakql"))

(define rust-thiserror-1.0.64
  (crate-source "thiserror" "1.0.64"
                "114s8lmssxl0c2480s671am88vzlasbaikxbvfv8pyqrq6mzh2nm"))

(define rust-thiserror-1.0.69
  (crate-source "thiserror" "1.0.69"
                "0lizjay08agcr5hs9yfzzj6axs53a2rgx070a1dsi3jpkcrzbamn"))

(define rust-thiserror-2.0.12
  (crate-source "thiserror" "2.0.12"
                "024791nsc0np63g2pq30cjf9acj38z3jwx9apvvi8qsqmqnqlysn"))

(define rust-thiserror-2.0.17
  (crate-source "thiserror" "2.0.17"
                "1j2gixhm2c3s6g96vd0b01v0i0qz1101vfmw0032mdqj1z58fdgn"))

(define rust-thiserror-2.0.18
  (crate-source "thiserror" "2.0.18"
                "1i7vcmw9900bvsmay7mww04ahahab7wmr8s925xc083rpjybb222"))

(define rust-thiserror-impl-1.0.64
  (crate-source "thiserror-impl" "1.0.64"
                "1hvzmjx9iamln854l74qyhs0jl2pg3hhqzpqm9p8gszmf9v4x408"))

(define rust-thiserror-impl-1.0.69
  (crate-source "thiserror-impl" "1.0.69"
                "1h84fmn2nai41cxbhk6pqf46bxqq1b344v8yz089w1chzi76rvjg"))

(define rust-thiserror-impl-2.0.12
  (crate-source "thiserror-impl" "2.0.12"
                "07bsn7shydaidvyyrm7jz29vp78vrxr9cr9044rfmn078lmz8z3z"))

(define rust-thiserror-impl-2.0.17
  (crate-source "thiserror-impl" "2.0.17"
                "04y92yjwg1a4piwk9nayzjfs07sps8c4vq9jnsfq9qvxrn75rw9z"))

(define rust-thiserror-impl-2.0.18
  (crate-source "thiserror-impl" "2.0.18"
                "1mf1vrbbimj1g6dvhdgzjmn6q09yflz2b92zs1j9n3k7cxzyxi7b"))

(define rust-thread-local-1.1.9
  (crate-source "thread_local" "1.1.9"
                "1191jvl8d63agnq06pcnarivf63qzgpws5xa33hgc92gjjj4c0pn"))

(define rust-threadpool-1.8.1
  (crate-source "threadpool" "1.8.1"
                "1amgfyzvynbm8pacniivzq9r0fh3chhs7kijic81j76l6c5ycl6h"))

(define rust-tiff-0.10.3
  (crate-source "tiff" "0.10.3"
                "0vrkdk9cdk07rh7iifcxpn6m8zv3wz695mizhr8rb3gfgzg0b5mg"
                #:snippet '(delete-file-recursively "tests")))

(define rust-tikv-jemalloc-sys-0.6.0+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
  (crate-source "tikv-jemalloc-sys"
                "0.6.0+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7"
                "0baf5vjpg9ipa388md4yxim77rdblnk8r95mnp1akbqjcj860g6d"
                #:snippet '(delete-file-recursively "jemalloc")))

(define rust-tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
  (crate-source "tikv-jemalloc-sys"
                "0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7"
                "0frahmfl05hppiy1sz9g14qb5jv2q4wr323d83xcx8l6mfrab2nd"
                #:snippet '(delete-file-recursively "jemalloc")))

(define rust-tikv-jemallocator-0.6.0
  (crate-source "tikv-jemallocator" "0.6.0"
                "0r985npb7d9hrbs3mb0bkfbv0nvzjpgvzsbpyj21bn0qhpqmzv2c"
                #:snippet '(delete-file ".Cargo.toml.swp")))

(define rust-tikv-jemallocator-0.6.1
  (crate-source "tikv-jemallocator" "0.6.1"
                "0fh55m13396lii5wj69qh547fq9n2k7r3cczwrkhaklmgwrb8n83"))

(define rust-time-0.3.36
  (crate-source "time" "0.3.36"
                "11g8hdpahgrf1wwl2rpsg5nxq3aj7ri6xr672v4qcij6cgjqizax"))

(define rust-time-0.3.46
  (crate-source "time" "0.3.46"
                "1r9mspjngbg7cx0psfap4q5jnd9mzj729f44i9497bbxkdyqpacx"))

(define rust-time-0.3.47
  (crate-source "time" "0.3.47"
                "0b7g9ly2iabrlgizliz6v5x23yq5d6bpp0mqz6407z1s526d8fvl"))

(define rust-time-core-0.1.2
  (crate-source "time-core" "0.1.2"
                "1wx3qizcihw6z151hywfzzyd1y5dl804ydyxci6qm07vbakpr4pg"))

(define rust-time-core-0.1.8
  (crate-source "time-core" "0.1.8"
                "1jidl426mw48i7hjj4hs9vxgd9lwqq4vyalm4q8d7y4iwz7y353n"))

(define rust-time-macros-0.2.18
  (crate-source "time-macros" "0.2.18"
                "1kqwxvfh2jkpg38fy673d6danh1bhcmmbsmffww3mphgail2l99z"))

(define rust-time-macros-0.2.26
  (crate-source "time-macros" "0.2.26"
                "1i0xc0gyx6hrl3z2yx8zs3jbspacgm2455n90mlfbkidmh5n3k3q"))

(define rust-time-macros-0.2.27
  (crate-source "time-macros" "0.2.27"
                "058ja265waq275wxvnfwavbz9r1hd4dgwpfn7a1a9a70l32y8w1f"))

(define rust-tiny-keccak-2.0.2
  (crate-source "tiny-keccak" "2.0.2"
                "0dq2x0hjffmixgyf6xv9wgsbcxkd65ld0wrfqmagji8a829kg79c"))

(define rust-tiny-skia-0.12.0
  (crate-source "tiny-skia" "0.12.0"
                "1sliba6ghl038ig7r4wds7aq9v5x1swmdqxh1xipylpmm9gfxzs7"))

(define rust-tiny-skia-0.8.4
  (crate-source "tiny-skia" "0.8.4"
                "0rvapxnksdjy1rnzjlvi6dqijz843y9m2dv107ln24230fi9716z"
                #:snippet '(delete-file-recursively "tests")))

(define rust-tiny-skia-path-0.12.0
  (crate-source "tiny-skia-path" "0.12.0"
                "1fgfzl0mzf2vfcqk3817wxynhmvcza05jg2r0rysdk5c7xf3djpd"))

(define rust-tiny-skia-path-0.8.4
  (crate-source "tiny-skia-path" "0.8.4"
                "0z37bzd222q3dlahmaxp2mf1pg5v9qyz3x0j3phs0myxyg9vbgxd"))

(define rust-tinystr-0.8.1
  (crate-source "tinystr" "0.8.1"
                "12sc6h3hnn6x78iycm5v6wrs2xhxph0ydm43yyn7gdfw8l8nsksx"))

(define rust-tinystr-0.8.2
  (crate-source "tinystr" "0.8.2"
                "0sa8z88axdsf088hgw5p4xcyi6g3w3sgbb6qdp81bph9bk2fkls2"))

(define rust-tinytemplate-1.2.1
  (crate-source "tinytemplate" "1.2.1"
                "1g5n77cqkdh9hy75zdb01adxn45mkh9y40wdr7l68xpz35gnnkdy"))

(define rust-tinyvec-1.10.0
  (crate-source "tinyvec" "1.10.0"
                "1yhk0qdqyiaa4v2j9h8pzax5gxgwpz4da0lcphfil6g6pk1zv9dz"))

(define rust-tinyvec-1.11.0
  (crate-source "tinyvec" "1.11.0"
                "1wvycrghzmaysnw34kzwnf0mfx6r75045s24r214wnnjadqfcq9y"))

(define rust-tinyvec-1.8.0
  (crate-source "tinyvec" "1.8.0"
                "0f5rf6a2wzyv6w4jmfga9iw7rp9fp5gf4d604xgjsf3d9wgqhpj4"))

(define rust-tinyvec-1.9.0
  (crate-source "tinyvec" "1.9.0"
                "0w9w8qcifns9lzvlbfwa01y0skhr542anwa3rpn28rg82wgndcq9"))

(define rust-tinyvec-macros-0.1.1
  (crate-source "tinyvec_macros" "0.1.1"
                "081gag86208sc3y6sdkshgw3vysm5d34p431dzw0bshz66ncng0z"))

(define rust-tl-0.7.8.6e25b2e
  (origin
    (method git-fetch)
    (uri
     (git-reference
       (url "https://github.com/astral-sh/tl.git")
       (commit "6e25b2ee2513d75385101a8ff9f591ef51f314ec")))
    (file-name (git-file-name "rust-tl" "0.7.8.6e25b2e"))
    (sha256 (base32 "0r6wwvw1apsfzdhzvw2vinjb3nwbyly2ycx09yfqc0wrwiav6khp"))))

(define rust-tls-codec-0.4.2
  (crate-source "tls_codec" "0.4.2"
                "0sxzj0pdinn7fsc8aihqgfylsqi7z9jca0aqy3b8kfz28l9f1qhd"))

(define rust-tls-codec-derive-0.4.2
  (crate-source "tls_codec_derive" "0.4.2"
                "1gglj5cxkpv7i3jazffksrfy5h5242kdvsqawjm2yh1915lpcbid"))

(define rust-tokio-1.40.0
  (crate-source "tokio" "1.40.0"
                "166rllhfkyqp0fs7sxn6crv74iizi4wzd3cvxkcpmlk52qip1c72"))

(define rust-tokio-1.47.1
  (crate-source "tokio" "1.47.1"
                "0f2hp5v3payg6x04ijj67si1wsdhksskhmjs2k9p5f7bmpyrmr49"))

(define rust-tokio-1.48.0
  (crate-source "tokio" "1.48.0"
                "0244qva5pksy8gam6llf7bd6wbk2vkab9lx26yyf08dix810wdpz"))

(define rust-tokio-1.49.0
  (crate-source "tokio" "1.49.0"
                "11ix3pl03s0bp71q3wddrbf8xr0cpn47d7fzr6m42r3kswy918kj"))

(define rust-tokio-1.50.0
  (crate-source "tokio" "1.50.0"
                "0bc2c5kd57p2xd4l6hagb0bkrp798k5vw0f3xzzwy0sf6ws5xb97"))

(define rust-tokio-macros-2.5.0
  (crate-source "tokio-macros" "2.5.0"
                "1f6az2xbvqp7am417b78d1za8axbvjvxnmkakz9vr8s52czx81kf"))

(define rust-tokio-macros-2.6.0
  (crate-source "tokio-macros" "2.6.0"
                "19czvgliginbzyhhfbmj77wazqn2y8g27y2nirfajdlm41bphh5g"))

(define rust-tokio-macros-2.6.1
  (crate-source "tokio-macros" "2.6.1"
                "172nwz3s7mmh266hb8l5xdnc7v9kqahisppqhinfd75nz3ps4maw"))

(define rust-tokio-native-tls-0.3.1
  (crate-source "tokio-native-tls" "0.3.1"
                "1wkfg6zn85zckmv4im7mv20ca6b1vmlib5xwz9p7g19wjfmpdbmv"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-tokio-retry-0.3.0
  (crate-source "tokio-retry" "0.3.0"
                "0kr1hnm5dmb9gfkby88yg2xj8g6x4i4gipva0c8ca3xyxhvfnmvz"))

(define rust-tokio-rustls-0.24.1
  (crate-source "tokio-rustls" "0.24.1"
                "10bhibg57mqir7xjhb2xmf24xgfpx6fzpyw720a4ih8a737jg0y2"))

(define rust-tokio-rustls-0.26.2
  (crate-source "tokio-rustls" "0.26.2"
                "16wf007q3584j46wc4s0zc4szj6280g23hka6x6bgs50l4v7nwlf"))

(define rust-tokio-rustls-0.26.4
  (crate-source "tokio-rustls" "0.26.4"
                "0qggwknz9w4bbsv1z158hlnpkm97j3w8v31586jipn99byaala8p"))

(define rust-tokio-stream-0.1.17
  (crate-source "tokio-stream" "0.1.17"
                "0ix0770hfp4x5rh5bl7vsnr3d4iz4ms43i522xw70xaap9xqv9gc"))

(define rust-tokio-stream-0.1.18
  (crate-source "tokio-stream" "0.1.18"
                "0w3cj33605ab58wqd382gnla5pnd9hnr00xgg333np5bka04knij"))

(define rust-tokio-util-0.6.10
  (crate-source "tokio-util" "0.6.10"
                "01v5zkcxjdd5zaniqxxfl6isvd7y5qfmljpqsdyrfrvd3bh3x51n"))

(define rust-tokio-util-0.7.15
  (crate-source "tokio-util" "0.7.15"
                "1pypd9lm1fdnpw0779pqvc16qqrxjy63dgfm20ajhpbdmnlkk9b6"))

(define rust-tokio-util-0.7.18
  (crate-source "tokio-util" "0.7.18"
                "1600rd47pylwn7cap1k7s5nvdaa9j7w8kqigzp1qy7mh0p4cxscs"))

(define rust-toml-0.5.11
  (crate-source "toml" "0.5.11"
                "0d2266nx8b3n22c7k24x4428z6di8n83a9n466jm7a2hipfz1xzl"))

(define rust-toml-0.8.23
  (crate-source "toml" "0.8.23"
                "0qnkrq4lm2sdhp3l6cb6f26i8zbnhqb7mhbmksd550wxdfcyn6yw"))

(define rust-toml-0.9.11+spec-1.1.0
  (crate-source "toml" "0.9.11+spec-1.1.0"
                "0ikwmd5s9ndg6afxijaxjcgxw53sd9af3mmfzymf37rh92lckbzk"))

(define rust-toml-0.9.12+spec-1.1.0
  (crate-source "toml" "0.9.12+spec-1.1.0"
                "0qwqbrymqn88mg2yqyq3rj52z6p20448z0jxdbpjsbpwg5g894ng"))

(define rust-toml-0.9.5
  (crate-source "toml" "0.9.5"
                "1s7n4l40hvpf46jmgidfknnzpyblz4hip7gfkymgn2q0qlfrw4km"))

(define rust-toml-0.9.8
  (crate-source "toml" "0.9.8"
                "1n569s0dgdmqjy21wf85df7kx3vb1zgin3pc2rvy4j8lnqgqpp7h"))

(define rust-toml-1.0.3+spec-1.1.0
  (crate-source "toml" "1.0.3+spec-1.1.0"
                "033cc36cl3w7mfq9xzgxnslz573j06idzb94vd3q70dd36plwqf7"))

(define rust-toml-1.0.6+spec-1.1.0
  (crate-source "toml" "1.0.6+spec-1.1.0"
                "1z3gd04jal7r2jhnww4qvln5g4h1wlhvlsqwhdk6gqf9lcj136rr"))

(define rust-toml-datetime-0.6.11
  (crate-source "toml_datetime" "0.6.11"
                "077ix2hb1dcya49hmi1avalwbixmrs75zgzb3b2i7g2gizwdmk92"))

(define rust-toml-datetime-0.6.8
  (crate-source "toml_datetime" "0.6.8"
                "0hgv7v9g35d7y9r2afic58jvlwnf73vgd1mz2k8gihlgrf73bmqd"))

(define rust-toml-datetime-0.7.0
  (crate-source "toml_datetime" "0.7.0"
                "1qwivxqkjxxwcqsvfhxnphpwphci0grdfk197wyxfn1gj0z1rpms"))

(define rust-toml-datetime-0.7.3
  (crate-source "toml_datetime" "0.7.3"
                "0cs5f8y4rdsmmwipjclmq97lrwppjy2qa3vja4f9d5xwxcwvdkgj"))

(define rust-toml-datetime-0.7.5+spec-1.1.0
  (crate-source "toml_datetime" "0.7.5+spec-1.1.0"
                "0iqkgvgsxmszpai53dbip7sf2igic39s4dby29dbqf1h9bnwzqcj"))

(define rust-toml-datetime-1.0.0+spec-1.1.0
  (crate-source "toml_datetime" "1.0.0+spec-1.1.0"
                "0gpiaddhignli6whj52ysjxwmmy82r8qxihckzss8y4md5f5bhij"))

(define rust-toml-edit-0.22.22
  (crate-source "toml_edit" "0.22.22"
                "1xf7sxfzmnc45f75x302qrn5aph52vc8w226v59yhrm211i8vr2a"
                #:snippet '(delete-file-recursively "tests")))

(define rust-toml-edit-0.22.27
  (crate-source "toml_edit" "0.22.27"
                "16l15xm40404asih8vyjvnka9g0xs9i4hfb6ry3ph9g419k8rzj1"))

(define rust-toml-edit-0.23.10+spec-1.0.0
  (crate-source "toml_edit" "0.23.10+spec-1.0.0"
                "0saj5c676j8a3sqaj9akkp09wambg8aflji4zblwwa70azvvkj44"))

(define rust-toml-edit-0.23.4
  (crate-source "toml_edit" "0.23.4"
                "14yfvnljknmh8bp0n2szl8fbxslnwgzsjz9vcvhxlfhdiwdzy4bj"))

(define rust-toml-edit-0.24.0+spec-1.1.0
  (crate-source "toml_edit" "0.24.0+spec-1.1.0"
                "17phsw24qy7npya4b0m3f1ibs43hxypjq4lij5nhl5r0b4c0nx4c"))

(define rust-toml-parser-1.0.2
  (crate-source "toml_parser" "1.0.2"
                "042wp5ni22yqcbrfqq9c63g2vbbp4m59zamxw97hvacs8ipqhldm"))

(define rust-toml-parser-1.0.6+spec-1.1.0
  (crate-source "toml_parser" "1.0.6+spec-1.1.0"
                "0i5zxv5y3z9g6r3gm6ly4q0hhkahh013q4rys2fz04cf195qn6d3"))

(define rust-toml-parser-1.0.9+spec-1.1.0
  (crate-source "toml_parser" "1.0.9+spec-1.1.0"
                "1i54qpvvcppy8ybdn9gssas81vfzq0kmgkcnxzhyf8w9w0al8bbh"))

(define rust-toml-span-0.6.0
  (crate-source "toml-span" "0.6.0"
                "1azazpzmjay3axn8s4dyafl9fikyyl70bqphpxrj0r9bnvjk4raw"))

(define rust-toml-write-0.1.2
  (crate-source "toml_write" "0.1.2"
                "008qlhqlqvljp1gpp9rn5cqs74gwvdgbvs92wnpq8y3jlz4zi6ax"))

(define rust-toml-writer-1.0.2
  (crate-source "toml_writer" "1.0.2"
                "0r7x3m050c66s9lssaq965vmrsxvxj131db4fq0m5vrd3w4l5j7w"))

(define rust-toml-writer-1.0.4
  (crate-source "toml_writer" "1.0.4"
                "1wkvcdy1ymp2qfipmb74fv3xa7m7qz7ps9hndllasx1nfda2p2yz"))

(define rust-toml-writer-1.0.6+spec-1.1.0
  (crate-source "toml_writer" "1.0.6+spec-1.1.0"
                "01r6x42d1p8p5kzfsi1fm4dakm3w53vi69f2ivyqpvi1xm5g25mb"))

(define rust-tonic-0.14.4
  (crate-source "tonic" "0.14.4"
                "185r31mvp1y5flcbcapyksx8402xi33j0510c0ai392i03wacckz"))

(define rust-tonic-prost-0.14.4
  (crate-source "tonic-prost" "0.14.4"
                "0zv4q6jard712l7rxg119kvjlfc0kliv02lc3ydx1gw902f571lz"))

(define rust-tough-0.21.0
  (crate-source "tough" "0.21.0"
                "0qci1idijmv973h72l49d018q0irlzw4cpdgqaf5d5jnablhx3g8"
                #:snippet '(delete-file-recursively "tests")))

(define rust-tower-0.4.13
  (crate-source "tower" "0.4.13"
                "073wncyqav4sak1p755hf6vl66njgfc1z1g1di9rxx3cvvh9pymq"))

(define rust-tower-0.5.2
  (crate-source "tower" "0.5.2"
                "1ybmd59nm4abl9bsvy6rx31m4zvzp5rja2slzpn712y9b68ssffh"))

(define rust-tower-0.5.3
  (crate-source "tower" "0.5.3"
                "1m5i3a2z1sgs8nnz1hgfq2nr4clpdmizlp1d9qsg358ma5iyzrgb"))

(define rust-tower-http-0.6.6
  (crate-source "tower-http" "0.6.6"
                "1wh51y4rf03f91c6rvli6nwzsarx7097yx6sqlm75ag27pbjzj5d"))

(define rust-tower-http-0.6.8
  (crate-source "tower-http" "0.6.8"
                "1y514jwzbyrmrkbaajpwmss4rg0mak82k16d6588w9ncaffmbrnl"))

(define rust-tower-layer-0.3.3
  (crate-source "tower-layer" "0.3.3"
                "03kq92fdzxin51w8iqix06dcfgydyvx7yr6izjq0p626v9n2l70j"))

(define rust-tower-lsp-0.20.0
  (crate-source "tower-lsp" "0.20.0"
                "0245266rj84zgd4wv6nsnxcq7nkydqblrhxkv4l7cqm6ahmhbfnl"))

(define rust-tower-lsp-macros-0.9.0
  (crate-source "tower-lsp-macros" "0.9.0"
                "1yi2ahsndbb1xkw05dx95237bq9lq26i0h7ly8klp6hb9qnr1zc4"))

(define rust-tower-service-0.3.3
  (crate-source "tower-service" "0.3.3"
                "1hzfkvkci33ra94xjx64vv3pp0sq346w06fpkcdwjcid7zhvdycd"))

(define rust-tracing-0.1.40
  (crate-source "tracing" "0.1.40"
                "1vv48dac9zgj9650pg2b4d0j3w6f3x9gbggf43scq5hrlysklln3"))

(define rust-tracing-0.1.41
  (crate-source "tracing" "0.1.41"
                "1l5xrzyjfyayrwhvhldfnwdyligi1mpqm8mzbi2m1d6y6p2hlkkq"))

(define rust-tracing-0.1.43
  (crate-source "tracing" "0.1.43"
                "0iy6dyqk9ign880xw52snixrs507hj2xqyflaa4kf6aw1c5dj59d"))

(define rust-tracing-0.1.44
  (crate-source "tracing" "0.1.44"
                "006ilqkg1lmfdh3xhg3z762izfwmxcvz0w7m4qx2qajbz9i1drv3"))

(define rust-tracing-appender-0.2.4
  (crate-source "tracing-appender" "0.2.4"
                "1bxf7xvsr89glbq174cx0b9pinaacbhlmc85y1ssniv2rq5lhvbq"))

(define rust-tracing-attributes-0.1.27
  (crate-source "tracing-attributes" "0.1.27"
                "1rvb5dn9z6d0xdj14r403z0af0bbaqhg02hq4jc97g5wds6lqw1l"))

(define rust-tracing-attributes-0.1.30
  (crate-source "tracing-attributes" "0.1.30"
                "00v9bhfgfg3v101nmmy7s3vdwadb7ngc8c1iw6wai9vj9sv3lf41"))

(define rust-tracing-attributes-0.1.31
  (crate-source "tracing-attributes" "0.1.31"
                "1np8d77shfvz0n7camx2bsf1qw0zg331lra0hxb4cdwnxjjwz43l"))

(define rust-tracing-core-0.1.32
  (crate-source "tracing-core" "0.1.32"
                "0m5aglin3cdwxpvbg6kz0r9r0k31j48n0kcfwsp6l49z26k3svf0"))

(define rust-tracing-core-0.1.34
  (crate-source "tracing-core" "0.1.34"
                "0y3nc4mpnr79rzkrcylv5f5bnjjp19lsxwis9l4kzs97ya0jbldr"))

(define rust-tracing-core-0.1.35
  (crate-source "tracing-core" "0.1.35"
                "0v0az9hivci6bysd796za7g823gkasb8qmdqdsiwd2awmd7y413s"))

(define rust-tracing-core-0.1.36
  (crate-source "tracing-core" "0.1.36"
                "16mpbz6p8vd6j7sf925k9k8wzvm9vdfsjbynbmaxxyq6v7wwm5yv"))

(define rust-tracing-durations-export-0.3.1
  (crate-source "tracing-durations-export" "0.3.1"
                "1d846hy3qrcrfybzwa97dhq174mr96wvn0r73wln53rpxv7w5q1j"
                #:snippet '(delete-file-recursively "examples")))

(define rust-tracing-error-0.2.1
  (crate-source "tracing-error" "0.2.1"
                "1nzk6qcvhmxxy3lw1nj71anmfmvxlnk78l5lym1389vs1l1825cb"))

(define rust-tracing-futures-0.2.5
  (crate-source "tracing-futures" "0.2.5"
                "1wimg0iwa2ldq7xv98lvivvf3q9ykfminig8r1bs0ig22np9bl4p"))

(define rust-tracing-log-0.1.4
  (crate-source "tracing-log" "0.1.4"
                "1wmxawaz94sk52i4vs2wg5d5clyks972rqskrvc93rxl14ki2lgp"))

(define rust-tracing-log-0.2.0
  (crate-source "tracing-log" "0.2.0"
                "1hs77z026k730ij1a9dhahzrl0s073gfa2hm5p0fbl0b80gmz1gf"))

(define rust-tracing-opentelemetry-0.21.0
  (crate-source "tracing-opentelemetry" "0.21.0"
                "1j6kzqphczra4q7vz0wdb0zkqyfb6s81cgsyiz1dsa3qcrmpqckm"))

(define rust-tracing-opentelemetry-0.22.0
  (crate-source "tracing-opentelemetry" "0.22.0"
                "15jmwmbp6wz15bx20bfsmabx53wmlnd7wvzwz9hvkrq7aifc4yn6"))

(define rust-tracing-opentelemetry-0.23.0
  (crate-source "tracing-opentelemetry" "0.23.0"
                "1112kmckw0qwyckhbwarb230n4ldmfgzixr9jagbfjmy3fx19gm9"))

(define rust-tracing-opentelemetry-0.24.0
  (crate-source "tracing-opentelemetry" "0.24.0"
                "1r74gddb72ax88ypr9vwmxmjbgcn201cgv6axh5b92pj5d4h727n"))

(define rust-tracing-opentelemetry-0.25.0
  (crate-source "tracing-opentelemetry" "0.25.0"
                "0fzzhpcxngnxra56cxmslr5y6k0f1b4ghqv9vz41p4kxvba4wy59"))

(define rust-tracing-opentelemetry-0.26.0
  (crate-source "tracing-opentelemetry" "0.26.0"
                "1sldgg643i6j3aj3p6ai1xd5s4k78z10yxd0l9dxaykh4dnwbasy"))

(define rust-tracing-opentelemetry-0.27.0
  (crate-source "tracing-opentelemetry" "0.27.0"
                "02rnqyrk614cs8rmlziniqrzg4q0xjd2icxb5i312n3c7xfsyn6w"))

(define rust-tracing-opentelemetry-0.28.0
  (crate-source "tracing-opentelemetry" "0.28.0"
                "0lyhrf5mfbcbjs7gdgqx62kmf810xbkj7ymgy70bb6440pv73acp"))

(define rust-tracing-opentelemetry-0.29.0
  (crate-source "tracing-opentelemetry" "0.29.0"
                "0dnca0b7bxbp6gd64skkvzy3p58yjh35kvnxpggz7sfwd4jjs7vj"))

(define rust-tracing-opentelemetry-0.30.0
  (crate-source "tracing-opentelemetry" "0.30.0"
                "0i64g7cyrdpzkc2zixz8bd0v1icha63ifcdwpvc3z0gmsr5pd3px"))

(define rust-tracing-opentelemetry-0.31.0
  (crate-source "tracing-opentelemetry" "0.31.0"
                "171scb8d5ynxvnyvq7lm9wzn4fzk0jf124v49p8d01wmydcmkkyx"))

(define rust-tracing-serde-0.2.0
  (crate-source "tracing-serde" "0.2.0"
                "1wbgzi364vzfswfkvy48a3p0z5xmv98sx342r57sil70ggmiljvh"))

(define rust-tracing-subscriber-0.3.19
  (crate-source "tracing-subscriber" "0.3.19"
                "0220rignck8072i89jjsh140vmh14ydwpdwnifyaf3xcnpn9s678"))

(define rust-tracing-subscriber-0.3.20
  (crate-source "tracing-subscriber" "0.3.20"
                "1m9447bxq7236avgl6n5yb2aqwplrghm61dgipw03mh7ad7s2m10"))

(define rust-tracing-subscriber-0.3.22
  (crate-source "tracing-subscriber" "0.3.22"
                "07hz575a0p1c2i4xw3gs3hkrykhndnkbfhyqdwjhvayx4ww18c1g"))

(define rust-tracing-subscriber-0.3.23
  (crate-source "tracing-subscriber" "0.3.23"
                "06fkr0qhggvrs861d7f74pn3i3a10h5jsp4n70jj9ys5b675fzyb"))

(define rust-tracing-test-0.2.5
  (crate-source "tracing-test" "0.2.5"
                "0s0x076wpga7k1a3cl8da76rrgvs45zzq9rl6q75w3gy6qa8jysm"))

(define rust-tracing-test-0.2.6
  (crate-source "tracing-test" "0.2.6"
                "0l80kq8x2hm11dbhrkr6qljgn6z75qzzgffxqlj4ykaivd4c990r"))

(define rust-tracing-test-macro-0.2.5
  (crate-source "tracing-test-macro" "0.2.5"
                "0s3m7a3pycn8r4xyql5gv5b85sdrqp4w24k1aqy26zf80vdrsr84"))

(define rust-tracing-test-macro-0.2.6
  (crate-source "tracing-test-macro" "0.2.6"
                "179jcllv4gq1kwlp2kzaihqmx28bqislnrinda3cfrgvg9xq81md"))

(define rust-tracing-tree-0.4.0
  (crate-source "tracing-tree" "0.4.0"
                "175lqyfp6zq7jbj8m026xdp8p765pzgfdzfxahfggmdhy5wwlngl"))

(define rust-trash-5.2.5
  (crate-source "trash" "5.2.5"
                "1n4lgjyv1vhv8aydwp65w8bfj8k8835w8fhvn675cn7nzha3mfd9"))

(define rust-tree-house-0.3.0
  (crate-source "tree-house" "0.3.0"
                "16drgxag73ba809hrgrscfaxj2fx5sv17p84w0d1fbrr499aa3nh"))

(define rust-tree-house-bindings-0.2.3
  (crate-source "tree-house-bindings" "0.2.3"
                "089idy6dj5ylbijnabxy0400wpy8nwibfj0vq41xj0d3ricvpg6b"))

(define rust-tree-sitter-language-0.1.7
  (crate-source "tree-sitter-language" "0.1.7"
                "10hpwqd45v529p1q23d11k8wms7zifyda5s9yl7xa36ca3qr9680"))

(define rust-triomphe-0.1.15
  (crate-source "triomphe" "0.1.15"
                "0fazg0zgq2zbjx50vkwg1zxr8nxc9skqj9rpsqcpak4jiymcasfx"))

(define rust-trust-dns-proto-0.23.2
  (crate-source "trust-dns-proto" "0.23.2"
                "0x6kaa9vdzq5j6yx6ik0kmp76nd4d9c1x81ii54g8my1a4k1269i"
                #:snippet '(delete-file-recursively "tests")))

(define rust-trust-dns-resolver-0.23.2
  (crate-source "trust-dns-resolver" "0.23.2"
                "1rhbwg7v93yvl3p64skwhkx2zfh2abrx35g3fcy8nwgimz1yd8qh"))

(define rust-try-lock-0.2.5
  (crate-source "try-lock" "0.2.5"
                "0jqijrrvm1pyq34zn1jmy2vihd4jcrjlvsh4alkjahhssjnsn8g4"))

(define rust-tstr-0.2.4
  (crate-source "tstr" "0.2.4"
                "19yvgfipfrqjymvfi7cs6ipdc91f1dw2s2nxs1vf9ajby6a053kz"))

(define rust-tstr-proc-macros-0.2.2
  (crate-source "tstr_proc_macros" "0.2.2"
                "0yklq0k0s3c4y0k5f0qm13lw7nvz5z97x3yhmyw1if0cdc3250g7"))

(define rust-ttf-parser-0.18.1
  (crate-source "ttf-parser" "0.18.1"
                "0cvnn99d0i7bd25m9205rikjcscfji6xzqcp90w5aqcwmmqzf286"
                #:snippet '(for-each delete-file-recursively '("examples" "tests"))))

(define rust-ttf-parser-0.25.1
  (crate-source "ttf-parser" "0.25.1"
                "0cbgqglcwwjg3hirwq6xlza54w04mb5x02kf7zx4hrw50xmr1pyj"
                #:snippet '(for-each delete-file-recursively '("examples" "tests" "testing-tools"))))

(define rust-tungstenite-0.18.0
  (crate-source "tungstenite" "0.18.0"
                "1207jv8ciklgnqwjhxc1c1xhplrfab231191apyz0k6d56vnmvih"))

(define rust-twox-hash-2.1.2
  (crate-source "twox-hash" "2.1.2"
                "1721278f1yc5zvkpdb8gsb1x6nlfjdmwm5fk9ff3fismcxmi78wy"))

(define rust-type-map-0.5.1
  (crate-source "type-map" "0.5.1"
                "143v32wwgpymxfy4y8s694vyq0wdi7li4s5dmms5w59nj2yxnc6b"))

(define rust-typed-arena-2.0.2
  (crate-source "typed-arena" "2.0.2"
                "0shj0jpmglhgw2f1i4b33ycdzwd1z205pbs1rd5wx7ks2qhaxxka"))

(define rust-typed-path-0.12.2
  (crate-source "typed-path" "0.12.2"
                "0r2v2n0qypqn417fd60f0xl18lf760x58wm7wi8qgbfm8v7fc59h"))

(define rust-typed-path-0.12.3
  (crate-source "typed-path" "0.12.3"
                "03k051dafrnyg3lbm4c85zg0mpfhbn6l9aq4ryq8yyy8h2dzha4f"))

(define rust-typed-path-0.9.3
  (crate-source "typed-path" "0.9.3"
                "01v6ljly0rckmag91dqbaiqrh3ri8ym92m0lzhs7wsd98kymy842"))

(define rust-typeid-1.0.3
  (crate-source "typeid" "1.0.3"
                "0727ypay2p6mlw72gz3yxkqayzdmjckw46sxqpaj08v0b0r64zdw"))

(define rust-typenum-1.17.0
  (crate-source "typenum" "1.17.0"
                "09dqxv69m9lj9zvv6xw5vxaqx15ps0vxyy5myg33i0kbqvq0pzs2"))

(define rust-typenum-1.18.0
  (crate-source "typenum" "1.18.0"
                "0gwgz8n91pv40gabrr1lzji0b0hsmg0817njpy397bq7rvizzk0x"))

(define rust-typenum-1.19.0
  (crate-source "typenum" "1.19.0"
                "1fw2mpbn2vmqan56j1b3fbpcdg80mz26fm53fs16bq5xcq84hban"))

(define rust-typewit-1.14.2
  (crate-source "typewit" "1.14.2"
                "0wag2gf66s4qlb3x2x4v4hmhsjsph6wpq4jxsr1bif7xq1yaxhgq"))

(define rust-ubi-0.8.4
  (crate-source "ubi" "0.8.4"
                "1cdgmlxg0p39an2yn72l232i2km13p7l8vsimgx58iw142pc9x3q"
                #:snippet '(delete-file-recursively "test-data")))

(define rust-ucd-trie-0.1.7
  (crate-source "ucd-trie" "0.1.7"
                "0wc9p07sqwz320848i52nvyjvpsxkx3kv5bfbmm6s35809fdk5i8"))

(define rust-uds-windows-1.1.0
  (crate-source "uds_windows" "1.1.0"
                "1fb4y65pw0rsp0gyfyinjazlzxz1f6zv7j4zmb20l5pxwv1ypnl9"))

(define rust-uluru-3.1.0
  (crate-source "uluru" "3.1.0"
                "1njp6vvy1mm8idnsp6ljyxx5znfsk3xkmk9cr2am0vkfwmlj92kw"))

(define rust-unarray-0.1.4
  (crate-source "unarray" "0.1.4"
                "154smf048k84prsdgh09nkm2n0w0336v84jd4zikyn6v6jrqbspa"))

(define rust-unic-langid-0.9.6
  (crate-source "unic-langid" "0.9.6"
                "01bx59sqsx2jz4z7ppxq9kldcjq9dzadkmb2dr7iyc85kcnab2x2"))

(define rust-unic-langid-impl-0.9.6
  (crate-source "unic-langid-impl" "0.9.6"
                "0n66kdan4cz99n8ra18i27f7w136hmppi4wc0aa7ljsd0h4bzqfw"))

(define rust-unicase-2.7.0
  (crate-source "unicase" "2.7.0"
                "12gd74j79f94k4clxpf06l99wiv4p30wjr0qm04ihqk9zgdd9lpp"))

(define rust-unicase-2.8.1
  (crate-source "unicase" "2.8.1"
                "0fd5ddbhpva7wrln2iah054ar2pc1drqjcll0f493vj3fv8l9f3m"))

(define rust-unicase-2.9.0
  (crate-source "unicase" "2.9.0"
                "0hh1wrfd7807mfph2q67jsxqgw8hm82xg2fb8ln8cvblkwxbri6v"))

(define rust-unicode-bidi-0.3.17
  (crate-source "unicode-bidi" "0.3.17"
                "14vqdsnrm3y5anj6h5zz5s32w88crraycblb88d9k23k9ns7vcas"))

(define rust-unicode-bidi-0.3.18
  (crate-source "unicode-bidi" "0.3.18"
                "1xcxwbsqa24b8vfchhzyyzgj0l6bn51ib5v8j6krha0m77dva72w"))

(define rust-unicode-bidi-mirroring-0.1.0
  (crate-source "unicode-bidi-mirroring" "0.1.0"
                "150navn2n6barkzchv96n877i17m1754nzmy1282zmcjzdh25lan"))

(define rust-unicode-bidi-mirroring-0.4.0
  (crate-source "unicode-bidi-mirroring" "0.4.0"
                "1zirs1z3ahlwy7swg7apnm3pc6vix1g15q0kn6fx8rmvc266xyjx"))

(define rust-unicode-bom-2.0.3
  (crate-source "unicode-bom" "2.0.3"
                "05s2sqyjanqrbds3fxam35f92npp5ci2wz9zg7v690r0448mvv3y"))

(define rust-unicode-ccc-0.1.2
  (crate-source "unicode-ccc" "0.1.2"
                "1wbwny92wzmck2cix5h3r97h9z57x9831kadrs6jdy24lvpj09fc"))

(define rust-unicode-ccc-0.4.0
  (crate-source "unicode-ccc" "0.4.0"
                "0gjhxwx27ywm3rcbb0m5q20w8zxi51440b3ps6swi6ywpj4d8qff"))

(define rust-unicode-general-category-0.6.0
  (crate-source "unicode-general-category" "0.6.0"
                "1rv9715c94gfl0hzy4f2a9lw7i499756bq2968vqwhr1sb0wi092"))

(define rust-unicode-general-category-1.1.0
  (crate-source "unicode-general-category" "1.1.0"
                "0zv7q4fdnlawjxd75bpxfll33sf3db09xd13sv85pblkq7fkp68b"))

(define rust-unicode-id-0.3.5
  (crate-source "unicode-id" "0.3.5"
                "0qdmwsyi72c17v64h1is28f0gc2d3bvhjz264i998c270ibkq40h"))

(define rust-unicode-ident-1.0.13
  (crate-source "unicode-ident" "1.0.13"
                "1zm1xylzsdfvm2a5ib9li3g5pp7qnkv4amhspydvgbmd9k6mc6z9"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-ident-1.0.14
  (crate-source "unicode-ident" "1.0.14"
                "10ywa1pg0glgkr4l3dppjxizr9r2b7im0ycbfa0137l69z5fdfdd"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-ident-1.0.18
  (crate-source "unicode-ident" "1.0.18"
                "04k5r6sijkafzljykdq26mhjpmhdx4jwzvn1lh90g9ax9903jpss"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-ident-1.0.22
  (crate-source "unicode-ident" "1.0.22"
                "1x8xrz17vqi6qmkkcqr8cyf0an76ig7390j9cnqnk47zyv2gf4lk"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-ident-1.0.23
  (crate-source "unicode-ident" "1.0.23"
                "17m0v64a09qyp1b4jy2d9ywinp1ic2rd2jyxcjdvwy4qm0wd0zak"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-ident-1.0.24
  (crate-source "unicode-ident" "1.0.24"
                "0xfs8y1g7syl2iykji8zk5hgfi5jw819f5zsrbaxmlzwsly33r76"
                #:snippet '(delete-file-recursively "tests")))

(define rust-unicode-linebreak-0.1.5
  (crate-source "unicode-linebreak" "0.1.5"
                "07spj2hh3daajg335m4wdav6nfkl0f6c0q72lc37blr97hych29v"))

(define rust-unicode-normalization-0.1.24
  (crate-source "unicode-normalization" "0.1.24"
                "0mnrk809z3ix1wspcqy97ld5wxdb31f3xz6nsvg5qcv289ycjcsh"))

(define rust-unicode-normalization-0.1.25
  (crate-source "unicode-normalization" "0.1.25"
                "1s76dcrxw7vs32yhpi0p074apdc3s7lak7809f3qvclwij3zdm2z"))

(define rust-unicode-properties-0.1.4
  (crate-source "unicode-properties" "0.1.4"
                "07fpm3sqq7lm9gmgpxa93z31q933h3c3ypfwy4cdh6l42g3miw3x"))

(define rust-unicode-script-0.5.7
  (crate-source "unicode-script" "0.5.7"
                "07vwr9iddw5xwrj57hc6ig0mwmlzjdajj9lyfxqz9by9a2rj3d4z"))

(define rust-unicode-script-0.5.8
  (crate-source "unicode-script" "0.5.8"
                "1vmifpgd0map3frmvhszhl96k82crcry083prv05wii7p45x8fiq"))

(define rust-unicode-segmentation-1.12.0
  (crate-source "unicode-segmentation" "1.12.0"
                "14qla2jfx74yyb9ds3d2mpwpa4l4lzb9z57c6d2ba511458z5k7n"))

(define rust-unicode-truncate-1.1.0
  (crate-source "unicode-truncate" "1.1.0"
                "1gr7arjjhrhy8dww7hj8qqlws97xf9d276svr4hs6pxgllklcr5k"))

(define rust-unicode-truncate-2.0.0
  (crate-source "unicode-truncate" "2.0.0"
                "0c33c29m85wb5c0vbvz724f3rinsz0l5zjhh74pp0f7l1y307gwg"))

(define rust-unicode-truncate-2.0.1
  (crate-source "unicode-truncate" "2.0.1"
                "19g9af5v0a8xaigqbs9hi9csxkg1fff07ycilvwfaqw64fhq1cqn"))

(define rust-unicode-vo-0.1.0
  (crate-source "unicode-vo" "0.1.0"
                "151sha088v9jyfvbg5164xh4dk72g53b82xm4zzbf5dlagzqdlxi"))

(define rust-unicode-width-0.1.12
  (crate-source "unicode-width" "0.1.12"
                "1mk6mybsmi5py8hf8zy9vbgs4rw4gkdqdq3gzywd9kwf2prybxb8"))

(define rust-unicode-width-0.1.14
  (crate-source "unicode-width" "0.1.14"
                "1bzn2zv0gp8xxbxbhifw778a7fc93pa6a1kj24jgg9msj07f7mkx"))

(define rust-unicode-width-0.2.0
  (crate-source "unicode-width" "0.2.0"
                "1zd0r5vs52ifxn25rs06gxrgz8cmh4xpra922k0xlmrchib1kj0z"))

(define rust-unicode-width-0.2.1
  (crate-source "unicode-width" "0.2.1"
                "0k0mlq7xy1y1kq6cgv1r2rs2knn6rln3g3af50rhi0dkgp60f6ja"))

(define rust-unicode-width-0.2.2
  (crate-source "unicode-width" "0.2.2"
                "0m7jjzlcccw716dy9423xxh0clys8pfpllc5smvfxrzdf66h9b5l"))

(define rust-unicode-xid-0.2.6
  (crate-source "unicode-xid" "0.2.6"
                "0lzqaky89fq0bcrh6jj6bhlz37scfd8c7dsj5dq7y32if56c1hgb"))

(define rust-unit-prefix-0.5.1
  (crate-source "unit-prefix" "0.5.1"
                "05rq0asf2f1q5vrcv4bwf0c3y6q20asqkiqpr8wqyrfxyb7h4d1j"))

(define rust-unit-prefix-0.5.2
  (crate-source "unit-prefix" "0.5.2"
                "18xr6yhdvlxrv51y6js9npa3qhkzc5b1z4skr5kfzn7kkd449rc1"))

(define rust-universal-hash-0.5.1
  (crate-source "universal-hash" "0.5.1"
                "1sh79x677zkncasa95wz05b36134822w6qxmi1ck05fwi33f47gw"))

(define rust-unsafe-libyaml-0.2.11
  (crate-source "unsafe-libyaml" "0.2.11"
                "0qdq69ffl3v5pzx9kzxbghzn0fzn266i1xn70y88maybz9csqfk7"))

(define rust-unscanny-0.1.0
  (crate-source "unscanny" "0.1.0"
                "0ivbipc1rnq15fhzgna41p1h01ncq4shycii72f3x5d7czq2mpz9"))

(define rust-untrusted-0.7.1
  (crate-source "untrusted" "0.7.1"
                "0jkbqaj9d3v5a91pp3wp9mffvng1nhycx6sh4qkdd9qyr62ccmm1"))

(define rust-untrusted-0.9.0
  (crate-source "untrusted" "0.9.0"
                "1ha7ib98vkc538x0z60gfn0fc5whqdd85mb87dvisdcaifi6vjwf"
                #:snippet '(delete-file-recursively "mk")))

(define rust-ureq-2.12.1
  (crate-source "ureq" "2.12.1"
                "07f0qdn6459k4rmdnkivkz0y7j28vxh5c8q8sr0gcxgdfxiadl82"))

(define rust-ureq-3.1.4
  (crate-source "ureq" "3.1.4"
                "0njqfnfqbahady0357va33cqn64yq7x2yff0fylq4bb9mgdv376k"))

(define rust-ureq-3.2.0
  (crate-source "ureq" "3.2.0"
                "1z11gb6bmaq3h0qncrknmkc1pqdkck6d7rx7ybnwz1avawl7mjgx"))

(define rust-ureq-proto-0.5.3
  (crate-source "ureq-proto" "0.5.3"
                "0vzdcxabp5qs1b5mhsjb94mh82m12n40csm46icvwcphkpx9w7yq"))

(define rust-url-2.5.2
  (crate-source "url" "2.5.2"
                "0v2dx50mx7xzl9454cl5qmpjnhkbahmn59gd3apyipbgyyylsy12"))

(define rust-url-2.5.7
  (crate-source "url" "2.5.7"
                "0nzghdv0kcksyvri0npxbjzyx2ihprks5k590y77bld355m17g08"))

(define rust-url-2.5.8
  (crate-source "url" "2.5.8"
                "1v8f7nx3hpr1qh76if0a04sj08k86amsq4h8cvpw6wvk76jahrzz"))

(define rust-urlencoding-2.1.3
  (crate-source "urlencoding" "2.1.3"
                "1nj99jp37k47n0hvaz5fvz7z6jd0sb4ppvfy3nphr1zbnyixpy6s"))

(define rust-usage-lib-2.16.1
  (crate-source "usage-lib" "2.16.1"
                "05ylf0w5i8a7sqxzjx3b653kagds4w2wqnb7v6153ipd7ljl6rpp"))

(define rust-usvg-0.29.0
  (crate-source "usvg" "0.29.0"
                "0bl3f3hhnnsd4rfd9wm180ik1zrbx8zq52idm9l9z7b1c97bpdk3"))

(define rust-usvg-text-layout-0.29.0
  (crate-source "usvg-text-layout" "0.29.0"
                "1nxl310pci0fdpmqplbmz7yim8z7frd2gpi4n06qcpy33gh8clqr"))

(define rust-utf-8-0.7.6
  (crate-source "utf-8" "0.7.6"
                "1a9ns3fvgird0snjkd3wbdhwd3zdpc2h5gpyybrfr6ra5pkqxk09"))

(define rust-utf8-decode-1.0.1
  (crate-source "utf8-decode" "1.0.1"
                "1674kmm1pfv6s9pk0m92zkqdid4rggl077x24s4a16ikz8kynqfa"))

(define rust-utf8-iter-1.0.4
  (crate-source "utf8_iter" "1.0.4"
                "1gmna9flnj8dbyd8ba17zigrp9c4c3zclngf5lnb5yvz1ri41hdn"))

(define rust-utf8-width-0.1.7
  (crate-source "utf8-width" "0.1.7"
                "1qwj8c0fg8cpn8hq7c9xzz26kdz6ci32bf0madz57a2xi578vgc6"))

(define rust-utf8-width-0.1.8
  (crate-source "utf8-width" "0.1.8"
                "14d08vrz878wqpmqw46yl5l1vwmdf00zx4i49z8iahdmf3cw14hj"))

(define rust-utf8parse-0.2.2
  (crate-source "utf8parse" "0.2.2"
                "088807qwjq46azicqwbhlmzwrbkz7l4hpw43sdkdyyk524vdxaq6"))

(define rust-uuid-1.17.0
  (crate-source "uuid" "1.17.0"
                "07ckq4fdiygy02gmislzfp727hx9zw6lskk9dbcds5ax3sfikx1w"))

(define rust-uuid-1.18.1
  (crate-source "uuid" "1.18.1"
                "18kh01qmfayn4psap52x8xdjkzw2q8bcbpnhhxjs05dr22mbi1rg"))

(define rust-uuid-1.19.0
  (crate-source "uuid" "1.19.0"
                "0jjbclx3f36fjl6jjh8f022q0m76v3cfh61y6z6jgl2b3f359q72"))

(define rust-uuid-1.20.0
  (crate-source "uuid" "1.20.0"
                "0vwpi7vnwjsfcx58nfks9sgmsz4wpbsk06qlwhgxf34v265x6j7f"))

(define rust-uuid-1.21.0
  (crate-source "uuid" "1.21.0"
                "1nsxfd17gfkvl1jmwcy5lnq6z32b8kf19is04byl6b95an2k6wmn"))

(define rust-uuid-1.22.0
  (crate-source "uuid" "1.22.0"
                "0dvsfn44sddhyhlhk7m3i559wyb125h86799fm5abky0067kr3d6"))

(define rust-uv-auth-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-build-backend-0.1.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-build-frontend-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-cache-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-cache-info-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-cache-key-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-client-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-configuration-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-console-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-dirs-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-dispatch-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-distribution-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-distribution-filename-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-distribution-types-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-extract-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-flags-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-fs-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-git-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-git-types-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-globfilter-0.1.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-install-wheel-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-installer-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-keyring-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-macros-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-metadata-0.1.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-normalize-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-once-map-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-options-metadata-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-pep440-0.7.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-pep508-0.6.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-platform-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-platform-tags-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-preview-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-pypi-types-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-python-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-redacted-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-requirements-0.1.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-requirements-txt-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-resolver-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-scripts-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-settings-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-shell-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-small-str-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-state-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-static-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-torch-0.1.0.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-trampoline-builder-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-types-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-version-0.9.5.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-virtualenv-0.0.4.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-warnings-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uv-workspace-0.0.1.d5f3933
  package:rust-uv-for-pixi)

(define rust-uzers-0.12.2
  (crate-source "uzers" "0.12.2"
                "13g1igzqpn5jvsbcp45rs2pw9fsxa1f8pp6j250mpqpy3bxpb0hb"))

(define rust-v-frame-0.3.9
  (crate-source "v_frame" "0.3.9"
                "1qkvb4ks33zck931vzqckjn36hkngj6l2cwmvfsnlpc7r0kpfsv6"))

(define rust-valuable-0.1.1
  (crate-source "valuable" "0.1.1"
                "0r9srp55v7g27s5bg7a2m095fzckrcdca5maih6dy9bay6fflwxs"))

(define rust-value-trait-0.12.1
  (crate-source "value-trait" "0.12.1"
                "0nfb12mvbzypbskq5q6gxbc64xprw8i5v45k06jj01xg6g3z104f"))

(define rust-varisat-0.2.2
  (crate-source "varisat" "0.2.2"
                "1bvwh2bk80a5nci3sd3p205200c6pmbgd5f299krd48y3n2hkrpb"))

(define rust-varisat-checker-0.2.2
  (crate-source "varisat-checker" "0.2.2"
                "0fvndkgd2ypgr9rygnj0glxk0492696qw6xqysc6xv8kb5y9fp0k"))

(define rust-varisat-dimacs-0.2.2
  (crate-source "varisat-dimacs" "0.2.2"
                "0di68140imf7nfhhipkqllrp5m6f1iqsxxrrm70087xy457fw79x"))

(define rust-varisat-formula-0.2.2
  (crate-source "varisat-formula" "0.2.2"
                "08256rfjdmvfxjjw162r6l5ipfd46in9vx1sdmnhgndzp51map1r"))

(define rust-varisat-internal-macros-0.2.2
  (crate-source "varisat-internal-macros" "0.2.2"
                "13a0297kq3qhk6wa59sd44zjlhn0qs358ia8g2m6dl236mvwwbk0"))

(define rust-varisat-internal-proof-0.2.2
  (crate-source "varisat-internal-proof" "0.2.2"
                "01yj4zalzp6x6wa0yr3xl8v1q51xh1vgjr3dnxvz12h1r5xvnqv1"))

(define rust-vcpkg-0.2.15
  (crate-source "vcpkg" "0.2.15"
                "09i4nf5y8lig6xgj3f7fyrvzd3nlaw4znrihw8psidvv5yk4xkdc"
                #:snippet '(delete-file-recursively "test-data")))

(define rust-vec-mut-scan-0.3.0
  (crate-source "vec_mut_scan" "0.3.0"
                "1lkz66l8z13lvjll69s23vrca12inpyyh00kwg0djqsyil563vb8"))

(define rust-vergen-9.1.0
  (crate-source "vergen" "9.1.0"
                "0xdgrs146p81vbhg5y8svch3cghyi3yf07p8c7i8v7k3v3va2jdq"))

(define rust-vergen-gitcl-9.1.0
  (crate-source "vergen-gitcl" "9.1.0"
                "1f8m3ldbg7a0kdn274s6h7iqm8h6yw3sb5pwv2ydd1d0019kpzvp"))

(define rust-vergen-lib-9.1.0
  (crate-source "vergen-lib" "9.1.0"
                "0sd5b5d5ygwi86k1b4n9vipqmyxqn4pr7qcs48pycncwgsx2jjmk"))

(define rust-version-check-0.9.5
  (crate-source "version_check" "0.9.5"
                "0nhhi4i5x89gm911azqbn7avs9mdacw2i3vcz3cnmz3mv4rqz4hb"))

(define rust-version-ranges-0.1.1.d8efd77
  package:rust-pubgrub-for-pixi)

(define rust-versions-6.3.2
  (crate-source "versions" "6.3.2"
                "0ff12avdiqhiv6nanikkjl1x3s2y7amkj3r5nivb7zficf5ljpgj"))

(define rust-versions-7.0.0
  (crate-source "versions" "7.0.0"
                "0zv6yrcawih442nnc2c1933a1b6qr2qvfdx80w98558prq8yb9w0"))

(define rust-vsimd-0.8.0
  (crate-source "vsimd" "0.8.0"
                "0r4wn54jxb12r0x023r5yxcrqk785akmbddqkcafz9fm03584c2w"))

(define rust-vt-push-parser-0.11.0
  (crate-source "vt-push-parser" "0.11.0"
                "00id2xn3v1h70kg2php88rqaci1pn09gp581x4cnizc6sf08z2hz"))

(define rust-vt-push-parser-0.13.1
  (crate-source "vt-push-parser" "0.13.1"
                "1rzhsny9r4mqhrj65lfqx1j8f86dks9dx74x27ccll2s7kakkgyd"))

(define rust-vt100-0.16.2
  (crate-source "vt100" "0.16.2"
                "1nbgsgamgibyx6y4xiyk6nkz7zggzbs6s445wq4yd0zsp1gzfkq5"))

(define rust-vte-0.14.1
  (crate-source "vte" "0.14.1"
                "0xy01fgkzb2080prh2ncd8949hm2248fc5wf1lryhdrhxzbxq7r3"
                #:snippet '(delete-file-recursively "tests")))

(define rust-vte-0.15.0
  (crate-source "vte" "0.15.0"
                "1g9xgnw7q7zdwgfqa6zfcfsp92wn0j0h13kzsqy0dq3c80c414m5"
                #:snippet '(delete-file-recursively "tests")))

(define rust-vtparse-0.6.2
  (crate-source "vtparse" "0.6.2"
                "1l5yz9650zhkaffxn28cvfys7plcw2wd6drajyf41pshn37jm6vd"))

(define rust-wait-timeout-0.2.0
  (crate-source "wait-timeout" "0.2.0"
                "1xpkk0j5l9pfmjfh1pi0i89invlavfrd9av5xp0zhxgb29dhy84z"))

(define rust-wait-timeout-0.2.1
  (crate-source "wait-timeout" "0.2.1"
                "04azqv9mnfxgvnc8j2wp362xraybakh2dy1nj22gj51rdl93pb09"))

(define rust-waker-fn-1.2.0
  (crate-source "waker-fn" "1.2.0"
                "1dvk0qsv88kiq22x8w0qz0k9nyrxxm5a9a9czdwdvvhcvjh12wii"))

(define rust-walkdir-2.5.0
  (crate-source "walkdir" "2.5.0"
                "0jsy7a710qv8gld5957ybrnc07gavppp963gs32xk4ag8130jy99"
                #:snippet '(for-each delete-file-recursively '("compare" "src/tests"))))

(define rust-want-0.3.1
  (crate-source "want" "0.3.1"
                "03hbfrnvqqdchb5kgxyavb9jabwza0dmh2vw5kg0dq8rxl57d9xz"))

(define rust-wasi-0.11.0+wasi-snapshot-preview1
  (crate-source "wasi" "0.11.0+wasi-snapshot-preview1"
                "08z4hxwkpdpalxjps1ai9y7ihin26y9f476i53dv98v45gkqg3cw"))

(define rust-wasi-0.11.1+wasi-snapshot-preview1
  (crate-source "wasi" "0.11.1+wasi-snapshot-preview1"
                "0jx49r7nbkbhyfrfyhz0bm4817yrnxgd3jiwwwfv0zl439jyrwyc"))

(define rust-wasi-0.14.2+wasi-0.2.4
  (crate-source "wasi" "0.14.2+wasi-0.2.4"
                "1cwcqjr3dgdq8j325awgk8a715h0hg0f7jqzsb077n4qm6jzk0wn"))

(define rust-wasip2-1.0.1+wasi-0.2.4
  (crate-source "wasip2" "1.0.1+wasi-0.2.4"
                "1rsqmpspwy0zja82xx7kbkbg9fv34a4a2if3sbd76dy64a244qh5"))

(define rust-wasip2-1.0.2+wasi-0.2.9
  (crate-source "wasip2" "1.0.2+wasi-0.2.9"
                "1xdw7v08jpfjdg94sp4lbdgzwa587m5ifpz6fpdnkh02kwizj5wm"))

(define rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
  (crate-source "wasip3" "0.4.0+wasi-0.3.0-rc-2026-01-06"
                "19dc8p0y2mfrvgk3qw3c3240nfbylv22mvyxz84dqpgai2zzha2l"))

(define rust-wasite-0.1.0
  (crate-source "wasite" "0.1.0"
                "0nw5h9nmcl4fyf4j5d4mfdjfgvwi1cakpi349wc4zrr59wxxinmq"))

(define rust-wasm-bindgen-0.2.100
  (crate-source "wasm-bindgen" "0.2.100"
                "1x8ymcm6yi3i1rwj78myl1agqv2m86i648myy3lc97s9swlqkp0y"))

(define rust-wasm-bindgen-0.2.106
  (crate-source "wasm-bindgen" "0.2.106"
                "1zc0pcyv0w1dhp8r7ybmmfjsf4g18q784h0k7mv2sjm67x1ryx8d"))

(define rust-wasm-bindgen-0.2.108
  (crate-source "wasm-bindgen" "0.2.108"
                "0rl5pn80sdhj2p2r28lp3k50a8mpppzgwzssz2f3jdqyxhq4l0k4"))

(define rust-wasm-bindgen-0.2.114
  (crate-source "wasm-bindgen" "0.2.114"
                "13nkhw552hpllrrmkd2x9y4bmcxr82kdpky2n667kqzcq6jzjck5"))

(define rust-wasm-bindgen-0.2.115
  (crate-source "wasm-bindgen" "0.2.115"
                "0nj9a27y6am4qpjx7j6bmxdfsqc12fmyzic9d8wkwqxp2y8dc8v5"))

(define rust-wasm-bindgen-0.2.93
  (crate-source "wasm-bindgen" "0.2.93"
                "1dfr7pka5kwvky2fx82m9d060p842hc5fyyw8igryikcdb0xybm8"))

(define rust-wasm-bindgen-backend-0.2.100
  (crate-source "wasm-bindgen-backend" "0.2.100"
                "1ihbf1hq3y81c4md9lyh6lcwbx6a5j0fw4fygd423g62lm8hc2ig"))

(define rust-wasm-bindgen-backend-0.2.93
  (crate-source "wasm-bindgen-backend" "0.2.93"
                "0yypblaf94rdgqs5xw97499xfwgs1096yx026d6h88v563d9dqwx"))

(define rust-wasm-bindgen-futures-0.4.50
  (crate-source "wasm-bindgen-futures" "0.4.50"
                "0q8ymi6i9r3vxly551dhxcyai7nc491mspj0j1wbafxwq074fpam"))

(define rust-wasm-bindgen-futures-0.4.58
  (crate-source "wasm-bindgen-futures" "0.4.58"
                "0vqywn9df5i6mms3sw47v3kj7rzx8ryghqq0xb4jk05fs1zyg9kh"))

(define rust-wasm-bindgen-futures-0.4.64
  (crate-source "wasm-bindgen-futures" "0.4.64"
                "1f3xnr40wwims4zhvh119dhwmffz4h4x82cffi118ri878mm5ig9"))

(define rust-wasm-bindgen-futures-0.4.65
  (crate-source "wasm-bindgen-futures" "0.4.65"
                "1w0jqa7prpbf97rh6x5lbisskssq0yvkim3wvdagm3bp3s2sy7rd"))

(define rust-wasm-bindgen-macro-0.2.100
  (crate-source "wasm-bindgen-macro" "0.2.100"
                "01xls2dvzh38yj17jgrbiib1d3nyad7k2yw9s0mpklwys333zrkz"))

(define rust-wasm-bindgen-macro-0.2.106
  (crate-source "wasm-bindgen-macro" "0.2.106"
                "1czfwzhqrkzyyhd3g58mdwb2jjk4q2pl9m1fajyfvfpq70k0vjs8"))

(define rust-wasm-bindgen-macro-0.2.108
  (crate-source "wasm-bindgen-macro" "0.2.108"
                "026nnvakp0w6j3ghpcxn31shj9wx8bv8x7nk3gkk40klkjfj72q0"))

(define rust-wasm-bindgen-macro-0.2.114
  (crate-source "wasm-bindgen-macro" "0.2.114"
                "1rhq9kkl7n0zjrag9p25xsi4aabpgfkyf02zn4xv6pqhrw7xb8hq"))

(define rust-wasm-bindgen-macro-0.2.115
  (crate-source "wasm-bindgen-macro" "0.2.115"
                "0rrfqcnijmkimjxz79vf68a6dzjvgxrzabq57pnh3xxjirsnqfjf"))

(define rust-wasm-bindgen-macro-0.2.93
  (crate-source "wasm-bindgen-macro" "0.2.93"
                "1kycd1xfx4d9xzqknvzbiqhwb5fzvjqrrn88x692q1vblj8lqp2q"))

(define rust-wasm-bindgen-macro-support-0.2.100
  (crate-source "wasm-bindgen-macro-support" "0.2.100"
                "1plm8dh20jg2id0320pbmrlsv6cazfv6b6907z19ys4z1jj7xs4a"))

(define rust-wasm-bindgen-macro-support-0.2.106
  (crate-source "wasm-bindgen-macro-support" "0.2.106"
                "0h6ddq6cc6jf9phsdh2a3x8lpjhmkya86ihfz3fdk4jzrpamkyyf"))

(define rust-wasm-bindgen-macro-support-0.2.108
  (crate-source "wasm-bindgen-macro-support" "0.2.108"
                "0m9sj475ypgifbkvksjsqs2gy3bq96f87ychch784m4gspiblmjj"))

(define rust-wasm-bindgen-macro-support-0.2.114
  (crate-source "wasm-bindgen-macro-support" "0.2.114"
                "1qriqqjpn922kv5c7f7627fj823k5aifv06j2gvwsiy5map4rkh3"))

(define rust-wasm-bindgen-macro-support-0.2.115
  (crate-source "wasm-bindgen-macro-support" "0.2.115"
                "1pzyanqchcq5xdhx4h4wdyd9c19dal0p68xvpi96p204g5ry47cj"))

(define rust-wasm-bindgen-macro-support-0.2.93
  (crate-source "wasm-bindgen-macro-support" "0.2.93"
                "0dp8w6jmw44srym6l752nkr3hkplyw38a2fxz5f3j1ch9p3l1hxg"))

(define rust-wasm-bindgen-shared-0.2.100
  (crate-source "wasm-bindgen-shared" "0.2.100"
                "0gffxvqgbh9r9xl36gprkfnh3w9gl8wgia6xrin7v11sjcxxf18s"))

(define rust-wasm-bindgen-shared-0.2.106
  (crate-source "wasm-bindgen-shared" "0.2.106"
                "1d0dh3jn77qz67n5zh0s3rvzlbjv926p0blq5bvng2v4gq2kiifb"))

(define rust-wasm-bindgen-shared-0.2.108
  (crate-source "wasm-bindgen-shared" "0.2.108"
                "04ix7v99rvj5730553j58pqsrwpf9sqazr60y3cchx5cr60ba08z"))

(define rust-wasm-bindgen-shared-0.2.114
  (crate-source "wasm-bindgen-shared" "0.2.114"
                "05lc6w64jxlk4wk8rjci4z61lhx2ams90la27a41gvi3qaw2d8vm"))

(define rust-wasm-bindgen-shared-0.2.115
  (crate-source "wasm-bindgen-shared" "0.2.115"
                "14sa6v10fb0wnjxh0saw3nx37bnrp8vp6lh4qqs8kda2z5m98gm9"))

(define rust-wasm-bindgen-shared-0.2.93
  (crate-source "wasm-bindgen-shared" "0.2.93"
                "1104bny0hv40jfap3hp8jhs0q4ya244qcrvql39i38xlghq0lan6"))

(define rust-wasm-encoder-0.244.0
  (crate-source "wasm-encoder" "0.244.0"
                "06c35kv4h42vk3k51xjz1x6hn3mqwfswycmr6ziky033zvr6a04r"))

(define rust-wasm-metadata-0.244.0
  (crate-source "wasm-metadata" "0.244.0"
                "02f9dhlnryd2l7zf03whlxai5sv26x4spfibjdvc3g9gd8z3a3mv"))

(define rust-wasm-streams-0.4.2
  (crate-source "wasm-streams" "0.4.2"
                "0rddn007hp6k2cm91mm9y33n79b0jxv0c3znzszcvv67hn6ks18m"))

(define rust-wasmparser-0.244.0
  (crate-source "wasmparser" "0.244.0"
                "1zi821hrlsxfhn39nqpmgzc0wk7ax3dv6vrs5cw6kb0v5v3hgf27"))

(define rust-wasmtime-jit-icache-coherence-32.0.1
  (crate-source "wasmtime-jit-icache-coherence" "32.0.1"
                "14m5dmmwlm10cr3gx3h5lbvx6327j5nll3r6vnnh21hafkfv7k13"))

(define rust-wasmtimer-0.4.2
  (crate-source "wasmtimer" "0.4.2"
                "0iilfhlx7frxi4j5v29nws6w2dbg88a501hvkf6mbs34difrpm6q"))

(define rust-wasmtimer-0.4.3
  (crate-source "wasmtimer" "0.4.3"
                "0jv45z8yvgn6jgqqhmd1rpakk0yhf13gr5s6hhskw0gak5mqsn8w"))

(define rust-wayland-backend-0.3.12
  (crate-source "wayland-backend" "0.3.12"
                "1yb4s5mbcis3z3gcmxq2lzgrcw2li7jsfr9ayi4gcsyrrja43rpy"))

(define rust-wayland-client-0.31.12
  (crate-source "wayland-client" "0.31.12"
                "1v1b2b2s0ld41psn3v2p3c6i590iz3r427czrf3c3dpv6yjzmrmq"))

(define rust-wayland-protocols-0.31.2
  (crate-source "wayland-protocols" "0.31.2"
                "1x310l1p6p3p3l76nl1l2yava9408dy77s605917zadlp1jz70cg"))

(define rust-wayland-protocols-wlr-0.2.0
  (crate-source "wayland-protocols-wlr" "0.2.0"
                "1mjww9psk2nc5hm2q4s3qas30rbzfg1sb6qgw518fbbcdfvn27xd"))

(define rust-wayland-scanner-0.31.8
  (crate-source "wayland-scanner" "0.31.8"
                "1qw971z9jcxdw8s371gx2anmwb95m59y38q3k11qxrk3d95yj8sl"))

(define rust-wayland-server-0.31.11
  (crate-source "wayland-server" "0.31.11"
                "1j8qn606nabs6xg4hd41kfjyr4123ddmqi9n3mqrgxfiz28ap5wj"))

(define rust-wayland-sys-0.31.8
  (crate-source "wayland-sys" "0.31.8"
                "1zdxrcl8paklwir0lag1i80k6h0iq1f80d925b4p9yaymk1vyv8y"))

(define rust-weak-table-0.3.2
  (crate-source "weak-table" "0.3.2"
                "0ja5zqr1bp5z8wv928y670frnxlj71v6x75g3sg6d6iyaallsgrj"))

(define rust-web-sys-0.3.77
  (crate-source "web-sys" "0.3.77"
                "1lnmc1ffbq34qw91nndklqqm75rasaffj2g4f8h1yvqqz4pdvdik"))

(define rust-web-sys-0.3.83
  (crate-source "web-sys" "0.3.83"
                "1b1pw450ig62xr0cy1wfjlbahvmi725jl64d150j0hacfy6q4clv"))

(define rust-web-sys-0.3.85
  (crate-source "web-sys" "0.3.85"
                "1645c202gyw21m6kxw4ya81vrapl40hlb8m9iqhjj8fra7jk4bii"))

(define rust-web-sys-0.3.91
  (crate-source "web-sys" "0.3.91"
                "1y91r8f4dy4iqgrr03swdzqffz6wmllrgninp8kgpaq4n5xs2jw5"))

(define rust-web-sys-0.3.92
  (crate-source "web-sys" "0.3.92"
                "157d0p462dnnry1bmqfvbskgwks91j4vb32v32qzqz2dgx8fikc4"))

(define rust-web-time-0.2.4
  (crate-source "web-time" "0.2.4"
                "1q6gk0nkwbfz30g1pz8g52mq00zjx7m5im36k3474aw73jdh8c5a"))

(define rust-web-time-1.1.0
  (crate-source "web-time" "1.1.0"
                "1fx05yqx83dhx628wb70fyy10yjfq1jpl20qfqhdkymi13rq0ras"))

(define rust-webbrowser-1.0.6
  (crate-source "webbrowser" "1.0.6"
                "15sc38k0j8ssgr4li6bgavmad8r46h4rc0zs68x3w8c5ywz29w80"))

(define rust-webpki-0.22.4
  (crate-source "webpki" "0.22.4"
                "0lwv7jdlcqjjqqhxcrapnyk5bz4lvr12q444b50gzl3krsjswqzd"
                #:snippet '(delete-file-recursively "tests")))

(define rust-webpki-root-certs-0.26.11
  (crate-source "webpki-root-certs" "0.26.11"
                "0gir7r0pb4lirqfx7gzgcw3pz3aj4hfmykri62svyvhlj7pz1ivm"))

(define rust-webpki-root-certs-1.0.5
  (crate-source "webpki-root-certs" "1.0.5"
                "1p05rj22vamgs9n34326vypxy3klmdbphqrjrxl3y4cb8309z8in"))

(define rust-webpki-root-certs-1.0.6
  (crate-source "webpki-root-certs" "1.0.6"
                "1jm844z3caldlsb4ycb2h7q6vw4awfdgmddmx2sgyxi6mjj1hkw0"))

(define rust-webpki-roots-0.26.11
  (crate-source "webpki-roots" "0.26.11"
                "1agpayg5zzf7m1a01q30jahlgmn5nwggbabdhq0in008pf5c66sj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-webpki-roots-1.0.2
  (crate-source "webpki-roots" "1.0.2"
                "1ck1wa1prinrvz3q34c3xp4cpa2f3i4x5npwgj0gpmikmg1q72by"
                #:snippet '(delete-file-recursively "tests")))

(define rust-webpki-roots-1.0.4
  (crate-source "webpki-roots" "1.0.4"
                "07jp2zgj3hjb60m1nwrasixdwazmzhh9y4bryy66wz6457q8x1xj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-webpki-roots-1.0.5
  (crate-source "webpki-roots" "1.0.5"
                "0b3j9ngc8fca3kg24f4jb4v9969vmdngv6s2i4wccxijhs0ddghj"
                #:snippet '(delete-file-recursively "tests")))

(define rust-webpki-roots-1.0.6
  (crate-source "webpki-roots" "1.0.6"
                "1v8brkarm4spqkjs6y5b67xixnz4zlg33d1wwxigz4rr0qyazkr2"
                #:snippet '(delete-file-recursively "tests")))

(define rust-weezl-0.1.10
  (crate-source "weezl" "0.1.10"
                "1wqnxqn8n90bgazs6djlibf58ppdxki4slblwp9lgnq0fwkv6ld7"))

(define rust-weezl-0.1.12
  (crate-source "weezl" "0.1.12"
                "122a1dhha6cib5az4ihcqlh60ns2bi6rskdv875p94lbvj6wk2m2"))

(define rust-wezterm-bidi-0.2.3
  (crate-source "wezterm-bidi" "0.2.3"
                "1v7kwmnxfplv9kgdmamn6csbn2ag5xjr0y6gs797slk0alsnw2hc"))

(define rust-wezterm-blob-leases-0.1.1
  (crate-source "wezterm-blob-leases" "0.1.1"
                "1dwf8bm3cwdi37fandwbk7nsfhn9spv4wm0l86gf551xv7vaybb9"))

(define rust-wezterm-color-types-0.3.0
  (crate-source "wezterm-color-types" "0.3.0"
                "15j29f60p1dc0msx50x940niyv9d5zpynavpcc6jf44hbkrixs3x"))

(define rust-wezterm-dynamic-0.2.1
  (crate-source "wezterm-dynamic" "0.2.1"
                "1b6mrk09xxiz66dj3912kmiq8rl7dqig6rwminkfmmhg287bcajz"))

(define rust-wezterm-dynamic-derive-0.1.1
  (crate-source "wezterm-dynamic-derive" "0.1.1"
                "0nspip7gwzmfn66fbnbpa2yik2sb97nckzmgir25nr4wacnwzh26"))

(define rust-wezterm-input-types-0.1.0
  (crate-source "wezterm-input-types" "0.1.0"
                "0zp557014d458a69yqn9dxfy270b6kyfdiynr5p4algrb7aas4kh"))

(define rust-which-7.0.3
  (crate-source "which" "7.0.3"
                "0qj7lx7v98hcs0rfw4xqw1ssn47v6h7hhak0ai4bbrfk7z747mi4"))

(define rust-which-8.0.0
  (crate-source "which" "8.0.0"
                "07dsqyvvyaqp3dbj4cdl3ib5fxhdf29l6vihm3pcihq666avpynk"))

(define rust-which-8.0.1
  (crate-source "which" "8.0.1"
                "1q54qi49227rkxidfkks3dsb2r9xyk7s9b8mz1j75cpvl3mlm0is"))

(define rust-whoami-1.6.1
  (crate-source "whoami" "1.6.1"
                "0zg9sz669vhqyxysn4lymnianj29jxs2vl6k2lqcl0kp0yslsjjx"))

(define rust-wide-0.7.33
  (crate-source "wide" "0.7.33"
                "00yd2sg83xvfrjjlwndyk49fjx8jlmlrz8byigndig32rf7dmr8c"))

(define rust-wide-0.8.3
  (crate-source "wide" "0.8.3"
                "1277lyj1q3sb3gf1fg7ys430xaq9xb0gdz4fqi4n2y744s6r1jhk"))

(define rust-widestring-1.1.0
  (crate-source "widestring" "1.1.0"
                "048kxd6iykzi5la9nikpc5hvpp77hmjf1sw43sl3z2dcdrmx66bj"))

(define rust-widestring-1.2.0
  (crate-source "widestring" "1.2.0"
                "0zg04qvpk2xysbbwhdgyilgn4p9igvyj9fhzl7pckam1khvz6z6x"))

(define rust-widestring-1.2.1
  (crate-source "widestring" "1.2.1"
                "0wg4qdbs70xqnlbm8wb0bs4idm2mxk3b6kaqwllsncmb2cqrq1kj"))

(define rust-winapi-0.3.9
  (crate-source "winapi" "0.3.9"
                "06gl025x418lchw1wxj64ycr7gha83m44cjr5sarhynd9xkrm0sw"))

(define rust-winapi-i686-pc-windows-gnu-0.4.0
  (crate-source "winapi-i686-pc-windows-gnu" "0.4.0"
                "1dmpa6mvcvzz16zg6d5vrfy4bxgg541wxrcip7cnshi06v38ffxc"
                #:snippet '(delete-file-recursively "lib")))

(define rust-winapi-util-0.1.11
  (crate-source "winapi-util" "0.1.11"
                "08hdl7mkll7pz8whg869h58c1r9y7in0w0pk8fm24qc77k0b39y2"))

(define rust-winapi-util-0.1.9
  (crate-source "winapi-util" "0.1.9"
                "1fqhkcl9scd230cnfj8apfficpf5c9vhwnk4yy9xfc1sw69iq8ng"))

(define rust-winapi-x86-64-pc-windows-gnu-0.4.0
  (crate-source "winapi-x86_64-pc-windows-gnu" "0.4.0"
                "0gqq64czqb64kskjryj8isp62m2sgvx25yyj3kpc2myh85w24bki"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-0.48.0
  (crate-source "windows" "0.48.0"
                "03vh89ilnxdxdh0n9np4ns4m10fvm93h3b0cc05ipg3qq1mqi1p6"))

(define rust-windows-0.56.0
  (crate-source "windows" "0.56.0"
                "0cp10nzrqgrlk91dpwxjcpzyy6imr5vxr5f898pss7nz3gq9vrhx"))

(define rust-windows-0.57.0
  (crate-source "windows" "0.57.0"
                "0hqid10bqvxa3pbpgvrh2cilf950lxsd9zqfv3rldc73v2s2qd0j"))

(define rust-windows-0.59.0
  (crate-source "windows" "0.59.0"
                "189ji8zy8mmy31k4vs0xrdmskfqvh4km13ifyvklnc4k1bp9m4bz"))

(define rust-windows-0.61.3
  (crate-source "windows" "0.61.3"
                "14v8dln7i4ccskd8danzri22bkjkbmgzh284j3vaxhd4cykx7awv"))

(define rust-windows-0.62.1
  (crate-source "windows" "0.62.1"
                "1b5q2nay1xwilqyh3kzc86wny7668pv29fkpdw623j33yfhw9rj9"))

(define rust-windows-0.62.2
  (crate-source "windows" "0.62.2"
                "10457l9ihrbw8j79z2v4plyjxkf6xvb5npd0lqwmkh702gpaszsj"))

(define rust-windows-aarch64-gnullvm-0.42.2
  (crate-source "windows_aarch64_gnullvm" "0.42.2"
                "1y4q0qmvl0lvp7syxvfykafvmwal5hrjb4fmv04bqs0bawc52yjr"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.48.5
  (crate-source "windows_aarch64_gnullvm" "0.48.5"
                "1n05v7qblg1ci3i567inc7xrkmywczxrs1z3lj3rkkxw18py6f1b"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.52.6
  (crate-source "windows_aarch64_gnullvm" "0.52.6"
                "1lrcq38cr2arvmz19v32qaggvj8bh1640mdm9c2fr877h0hn591j"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.53.0
  (crate-source "windows_aarch64_gnullvm" "0.53.0"
                "0r77pbpbcf8bq4yfwpz2hpq3vns8m0yacpvs2i5cn6fx1pwxbf46"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-gnullvm-0.53.1
  (crate-source "windows_aarch64_gnullvm" "0.53.1"
                "0lqvdm510mka9w26vmga7hbkmrw9glzc90l4gya5qbxlm1pl3n59"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.42.2
  (crate-source "windows_aarch64_msvc" "0.42.2"
                "0hsdikjl5sa1fva5qskpwlxzpc5q9l909fpl1w6yy1hglrj8i3p0"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.48.5
  (crate-source "windows_aarch64_msvc" "0.48.5"
                "1g5l4ry968p73g6bg6jgyvy9lb8fyhcs54067yzxpcpkf44k2dfw"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.52.6
  (crate-source "windows_aarch64_msvc" "0.52.6"
                "0sfl0nysnz32yyfh773hpi49b1q700ah6y7sacmjbqjjn5xjmv09"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.53.0
  (crate-source "windows_aarch64_msvc" "0.53.0"
                "0v766yqw51pzxxwp203yqy39ijgjamp54hhdbsyqq6x1c8gilrf7"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-aarch64-msvc-0.53.1
  (crate-source "windows_aarch64_msvc" "0.53.1"
                "01jh2adlwx043rji888b22whx4bm8alrk3khjpik5xn20kl85mxr"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-collections-0.2.0
  (crate-source "windows-collections" "0.2.0"
                "1s65anr609qvsjga7w971p6iq964h87670dkfqfypnfgwnswxviv"))

(define rust-windows-collections-0.3.1
  (crate-source "windows-collections" "0.3.1"
                "0bl5nxpipizmd3zl4n6bcijb0fnls93c9x0k3b7612ja8qpp2ghj"))

(define rust-windows-collections-0.3.2
  (crate-source "windows-collections" "0.3.2"
                "0436rjbkqn3j9m2v2lcmwwk0l3n2r57yvqb7fcy4m8d8y5ddkci3"))

(define rust-windows-core-0.52.0
  (crate-source "windows-core" "0.52.0"
                "1nc3qv7sy24x0nlnb32f7alzpd6f72l4p24vl65vydbyil669ark"))

(define rust-windows-core-0.56.0
  (crate-source "windows-core" "0.56.0"
                "19pj57bm0rzhlk0ghrccd3i5zvh0ghm52f8cmdc8d3yhs8pfb626"))

(define rust-windows-core-0.57.0
  (crate-source "windows-core" "0.57.0"
                "0bc3jxw2jw76xkk3ddvnp5b2m76qmbzv1qncgvb6qrlhl8wj9vfj"))

(define rust-windows-core-0.59.0
  (crate-source "windows-core" "0.59.0"
                "1kn1f0bf4rqynczkfgn543i170arbwp04pg1sjq8890isa7f2341"))

(define rust-windows-core-0.61.2
  (crate-source "windows-core" "0.61.2"
                "1qsa3iw14wk4ngfl7ipcvdf9xyq456ms7cx2i9iwf406p7fx7zf0"))

(define rust-windows-core-0.62.1
  (crate-source "windows-core" "0.62.1"
                "1aa94x61q0x39xnlzxjmahwck9i5p51xgzrz7m6hi1dj2rafwi38"))

(define rust-windows-core-0.62.2
  (crate-source "windows-core" "0.62.2"
                "1swxpv1a8qvn3bkxv8cn663238h2jccq35ff3nsj61jdsca3ms5q"))

(define rust-windows-future-0.2.1
  (crate-source "windows-future" "0.2.1"
                "13mdzcdn51ckpzp3frb8glnmkyjr1c30ym9wnzj9zc97hkll2spw"))

(define rust-windows-future-0.3.1
  (crate-source "windows-future" "0.3.1"
                "0jlsi8bmsv0lfmq6yqnjm39qw62794dq3m4wch6j085i4imxpwv8"))

(define rust-windows-future-0.3.2
  (crate-source "windows-future" "0.3.2"
                "1jq5qs2dwzf6rl60f8gr49z2mifxsrdh4y4yfdws467ya41gkmp1"))

(define rust-windows-i686-gnu-0.42.2
  (crate-source "windows_i686_gnu" "0.42.2"
                "0kx866dfrby88lqs9v1vgmrkk1z6af9lhaghh5maj7d4imyr47f6"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.48.5
  (crate-source "windows_i686_gnu" "0.48.5"
                "0gklnglwd9ilqx7ac3cn8hbhkraqisd0n83jxzf9837nvvkiand7"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.52.6
  (crate-source "windows_i686_gnu" "0.52.6"
                "02zspglbykh1jh9pi7gn8g1f97jh1rrccni9ivmrfbl0mgamm6wf"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.53.0
  (crate-source "windows_i686_gnu" "0.53.0"
                "1hvjc8nv95sx5vdd79fivn8bpm7i517dqyf4yvsqgwrmkmjngp61"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnu-0.53.1
  (crate-source "windows_i686_gnu" "0.53.1"
                "18wkcm82ldyg4figcsidzwbg1pqd49jpm98crfz0j7nqd6h6s3ln"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnullvm-0.52.6
  (crate-source "windows_i686_gnullvm" "0.52.6"
                "0rpdx1537mw6slcpqa0rm3qixmsb79nbhqy5fsm3q2q9ik9m5vhf"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnullvm-0.53.0
  (crate-source "windows_i686_gnullvm" "0.53.0"
                "04df1in2k91qyf1wzizvh560bvyzq20yf68k8xa66vdzxnywrrlw"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-gnullvm-0.53.1
  (crate-source "windows_i686_gnullvm" "0.53.1"
                "030qaxqc4salz6l4immfb6sykc6gmhyir9wzn2w8mxj8038mjwzs"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.42.2
  (crate-source "windows_i686_msvc" "0.42.2"
                "0q0h9m2aq1pygc199pa5jgc952qhcnf0zn688454i7v4xjv41n24"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.48.5
  (crate-source "windows_i686_msvc" "0.48.5"
                "01m4rik437dl9rdf0ndnm2syh10hizvq0dajdkv2fjqcywrw4mcg"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.52.6
  (crate-source "windows_i686_msvc" "0.52.6"
                "0rkcqmp4zzmfvrrrx01260q3xkpzi6fzi2x2pgdcdry50ny4h294"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.53.0
  (crate-source "windows_i686_msvc" "0.53.0"
                "0pcvb25fkvqnp91z25qr5x61wyya12lx8p7nsa137cbb82ayw7sq"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-i686-msvc-0.53.1
  (crate-source "windows_i686_msvc" "0.53.1"
                "1hi6scw3mn2pbdl30ji5i4y8vvspb9b66l98kkz350pig58wfyhy"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-implement-0.56.0
  (crate-source "windows-implement" "0.56.0"
                "16rgkvlx4syqmajfdwmkcvn6nvh126wjj8sg3jvsk5fdivskbz7n"))

(define rust-windows-implement-0.57.0
  (crate-source "windows-implement" "0.57.0"
                "1mqs7qypclnmx5r8yq5jy3g2d8i27vzag9yzzzxzpdnmb70ds1wi"))

(define rust-windows-implement-0.59.0
  (crate-source "windows-implement" "0.59.0"
                "1ha89vc4v4vabwdjkz46hdsnl2jp7ckpzw88qdca0j9g3q2pnmw3"))

(define rust-windows-implement-0.60.0
  (crate-source "windows-implement" "0.60.0"
                "0dm88k3hlaax85xkls4gf597ar4z8m5vzjjagzk910ph7b8xszx4"))

(define rust-windows-implement-0.60.2
  (crate-source "windows-implement" "0.60.2"
                "1psxhmklzcf3wjs4b8qb42qb6znvc142cb5pa74rsyxm1822wgh5"))

(define rust-windows-interface-0.56.0
  (crate-source "windows-interface" "0.56.0"
                "1k2prfxna0mw47f8gi8qhw9jfpw66bh2cqzs67sgipjfpx30b688"))

(define rust-windows-interface-0.57.0
  (crate-source "windows-interface" "0.57.0"
                "19zwlzr0q1z9s692681yb5w2lhvwcyx4v95s25hfdkd3isry9gi9"))

(define rust-windows-interface-0.59.1
  (crate-source "windows-interface" "0.59.1"
                "1a4zr8740gyzzhq02xgl6vx8l669jwfby57xgf0zmkcdkyv134mx"))

(define rust-windows-interface-0.59.3
  (crate-source "windows-interface" "0.59.3"
                "0n73cwrn4247d0axrk7gjp08p34x1723483jxjxjdfkh4m56qc9z"))

(define rust-windows-link-0.1.3
  (crate-source "windows-link" "0.1.3"
                "12kr1p46dbhpijr4zbwr2spfgq8i8c5x55mvvfmyl96m01cx4sjy"))

(define rust-windows-link-0.2.0
  (crate-source "windows-link" "0.2.0"
                "0r9w2z96d5phmm185aq92z54jp9h2nqisa4wgc71idxbc436rr25"))

(define rust-windows-link-0.2.1
  (crate-source "windows-link" "0.2.1"
                "1rag186yfr3xx7piv5rg8b6im2dwcf8zldiflvb22xbzwli5507h"))

(define rust-windows-numerics-0.2.0
  (crate-source "windows-numerics" "0.2.0"
                "1cf2j8nbqf0hqqa7chnyid91wxsl2m131kn0vl3mqk3c0rlayl4i"))

(define rust-windows-numerics-0.3.0
  (crate-source "windows-numerics" "0.3.0"
                "1n237cl7c9lkdxj2f32yvdih6jvb361q6h3pwii1xa5bw27lkqrc"))

(define rust-windows-numerics-0.3.1
  (crate-source "windows-numerics" "0.3.1"
                "09hgbg8pf89r4090yyhh9q29ppi7yyxkgmga9ascshy19a240bkf"))

(define rust-windows-registry-0.5.3
  (crate-source "windows-registry" "0.5.3"
                "17j9cxlnksdypanazss6cnh36v3rwvs86j4mpixwkvv5hz99x2jv"))

(define rust-windows-registry-0.6.0
  (crate-source "windows-registry" "0.6.0"
                "0afxxbrn20p2zl996z2nq4hjr4a037mrish0a0kvgzqjw5ygi49z"))

(define rust-windows-registry-0.6.1
  (crate-source "windows-registry" "0.6.1"
                "082p7l615qk8a4g8g15yipc5lghga6cgfhm74wm7zknwzgvjnx82"))

(define rust-windows-result-0.1.2
  (crate-source "windows-result" "0.1.2"
                "1y274q1v0vy21lhkgslpxpq1m08hvr1mcs2l88h1b1gcx0136f2y"))

(define rust-windows-result-0.3.4
  (crate-source "windows-result" "0.3.4"
                "1il60l6idrc6hqsij0cal0mgva6n3w6gq4ziban8wv6c6b9jpx2n"))

(define rust-windows-result-0.4.0
  (crate-source "windows-result" "0.4.0"
                "0zqn8kmmf7y9yw9g7q6pbcg9dbry9m03fqi0b92q767q0v1xr13h"))

(define rust-windows-result-0.4.1
  (crate-source "windows-result" "0.4.1"
                "1d9yhmrmmfqh56zlj751s5wfm9a2aa7az9rd7nn5027nxa4zm0bp"))

(define rust-windows-strings-0.3.1
  (crate-source "windows-strings" "0.3.1"
                "06bkhkyclbfchcsv5bnhz77r290k20m15glj2xq60ra0bp64iyl7"))

(define rust-windows-strings-0.4.2
  (crate-source "windows-strings" "0.4.2"
                "0mrv3plibkla4v5kaakc2rfksdd0b14plcmidhbkcfqc78zwkrjn"))

(define rust-windows-strings-0.5.0
  (crate-source "windows-strings" "0.5.0"
                "1nld65azvms87rdm2bdm8gskwdmsswh4pxbc8babxc2klmawc63j"))

(define rust-windows-strings-0.5.1
  (crate-source "windows-strings" "0.5.1"
                "14bhng9jqv4fyl7lqjz3az7vzh8pw0w4am49fsqgcz67d67x0dvq"))

(define rust-windows-sys-0.45.0
  (crate-source "windows-sys" "0.45.0"
                "1l36bcqm4g89pknfp8r9rl1w4bn017q6a8qlx8viv0xjxzjkna3m"))

(define rust-windows-sys-0.48.0
  (crate-source "windows-sys" "0.48.0"
                "1aan23v5gs7gya1lc46hqn9mdh8yph3fhxmhxlw36pn6pqc28zb7"))

(define rust-windows-sys-0.52.0
  (crate-source "windows-sys" "0.52.0"
                "0gd3v4ji88490zgb6b5mq5zgbvwv7zx1ibn8v3x83rwcdbryaar8"))

(define rust-windows-sys-0.59.0
  (crate-source "windows-sys" "0.59.0"
                "0fw5672ziw8b3zpmnbp9pdv1famk74f1l9fcbc3zsrzdg56vqf0y"))

(define rust-windows-sys-0.60.2
  (crate-source "windows-sys" "0.60.2"
                "1jrbc615ihqnhjhxplr2kw7rasrskv9wj3lr80hgfd42sbj01xgj"))

(define rust-windows-sys-0.61.0
  (crate-source "windows-sys" "0.61.0"
                "1ajpwsmzfcsa1r7i0dxzvfn24dp3525rcd7aq95ydvdj8171h0g2"))

(define rust-windows-sys-0.61.2
  (crate-source "windows-sys" "0.61.2"
                "1z7k3y9b6b5h52kid57lvmvm05362zv1v8w0gc7xyv5xphlp44xf"))

(define rust-windows-targets-0.42.2
  (crate-source "windows-targets" "0.42.2"
                "0wfhnib2fisxlx8c507dbmh97kgij4r6kcxdi0f9nk6l1k080lcf"))

(define rust-windows-targets-0.48.5
  (crate-source "windows-targets" "0.48.5"
                "034ljxqshifs1lan89xwpcy1hp0lhdh4b5n0d2z4fwjx2piacbws"))

(define rust-windows-targets-0.52.6
  (crate-source "windows-targets" "0.52.6"
                "0wwrx625nwlfp7k93r2rra568gad1mwd888h1jwnl0vfg5r4ywlv"))

(define rust-windows-targets-0.53.2
  (crate-source "windows-targets" "0.53.2"
                "1vwanhx2br7dh8mmrszdbcf01bccjr01mcyxcscxl4ffr7y6jvy6"))

(define rust-windows-targets-0.53.4
  (crate-source "windows-targets" "0.53.4"
                "0jxc6f032xb3bbb7mj9rlhky84w7vz7hkbsh8s2hcakdysvvfhid"))

(define rust-windows-targets-0.53.5
  (crate-source "windows-targets" "0.53.5"
                "1wv9j2gv3l6wj3gkw5j1kr6ymb5q6dfc42yvydjhv3mqa7szjia9"))

(define rust-windows-threading-0.1.0
  (crate-source "windows-threading" "0.1.0"
                "19jpn37zpjj2q7pn07dpq0ay300w65qx7wdp13wbp8qf5snn6r5n"))

(define rust-windows-threading-0.2.0
  (crate-source "windows-threading" "0.2.0"
                "06718prxhs52310s6qlfskrf5l6db33m8ll593xdwck9mn2z0ixb"))

(define rust-windows-threading-0.2.1
  (crate-source "windows-threading" "0.2.1"
                "0dsvsy33vxs0153z4n39sqkzx382cjjkrd46rb3z3zfak5dvsj9r"))

(define rust-windows-x86-64-gnu-0.42.2
  (crate-source "windows_x86_64_gnu" "0.42.2"
                "0dnbf2xnp3xrvy8v9mgs3var4zq9v9yh9kv79035rdgyp2w15scd"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.48.5
  (crate-source "windows_x86_64_gnu" "0.48.5"
                "13kiqqcvz2vnyxzydjh73hwgigsdr2z1xpzx313kxll34nyhmm2k"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.52.6
  (crate-source "windows_x86_64_gnu" "0.52.6"
                "0y0sifqcb56a56mvn7xjgs8g43p33mfqkd8wj1yhrgxzma05qyhl"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.53.0
  (crate-source "windows_x86_64_gnu" "0.53.0"
                "1flh84xkssn1n6m1riddipydcksp2pdl45vdf70jygx3ksnbam9f"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnu-0.53.1
  (crate-source "windows_x86_64_gnu" "0.53.1"
                "16d4yiysmfdlsrghndr97y57gh3kljkwhfdbcs05m1jasz6l4f4w"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.42.2
  (crate-source "windows_x86_64_gnullvm" "0.42.2"
                "18wl9r8qbsl475j39zvawlidp1bsbinliwfymr43fibdld31pm16"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.48.5
  (crate-source "windows_x86_64_gnullvm" "0.48.5"
                "1k24810wfbgz8k48c2yknqjmiigmql6kk3knmddkv8k8g1v54yqb"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.52.6
  (crate-source "windows_x86_64_gnullvm" "0.52.6"
                "03gda7zjx1qh8k9nnlgb7m3w3s1xkysg55hkd1wjch8pqhyv5m94"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.53.0
  (crate-source "windows_x86_64_gnullvm" "0.53.0"
                "0mvc8119xpbi3q2m6mrjcdzl6afx4wffacp13v76g4jrs1fh6vha"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-gnullvm-0.53.1
  (crate-source "windows_x86_64_gnullvm" "0.53.1"
                "1qbspgv4g3q0vygkg8rnql5c6z3caqv38japiynyivh75ng1gyhg"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.42.2
  (crate-source "windows_x86_64_msvc" "0.42.2"
                "1w5r0q0yzx827d10dpjza2ww0j8iajqhmb54s735hhaj66imvv4s"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.48.5
  (crate-source "windows_x86_64_msvc" "0.48.5"
                "0f4mdp895kkjh9zv8dxvn4pc10xr7839lf5pa9l0193i2pkgr57d"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.52.6
  (crate-source "windows_x86_64_msvc" "0.52.6"
                "1v7rb5cibyzx8vak29pdrk8nx9hycsjs4w0jgms08qk49jl6v7sq"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.53.0
  (crate-source "windows_x86_64_msvc" "0.53.0"
                "11h4i28hq0zlnjcaqi2xdxr7ibnpa8djfggch9rki1zzb8qi8517"
                #:snippet '(delete-file-recursively "lib")))

(define rust-windows-x86-64-msvc-0.53.1
  (crate-source "windows_x86_64_msvc" "0.53.1"
                "0l6npq76vlq4ksn4bwsncpr8508mk0gmznm6wnhjg95d19gzzfyn"
                #:snippet '(delete-file-recursively "lib")))

(define rust-winnow-0.6.20
  (crate-source "winnow" "0.6.20"
                "16y4i8z9vh8hazjxg5mvmq0c5i35wlk8rxi5gkq6cn5vlb0zxh9n"))

(define rust-winnow-0.6.24
  (crate-source "winnow" "0.6.24"
                "0fm0z1gk9wb47s1jhh889isz657kavd1yb3fhzbjmi657icimmy8"))

(define rust-winnow-0.7.12
  (crate-source "winnow" "0.7.12"
                "159y8inpy86xswmr4yig9hxss0v2fssyqy1kk12504n8jbsfpvgk"))

(define rust-winnow-0.7.14
  (crate-source "winnow" "0.7.14"
                "0a88ahjqhyn2ln1yplq2xsigm09kxqkdkkk2c2mfxkbzszln8lss"))

(define rust-winnow-0.7.15
  (crate-source "winnow" "0.7.15"
                "0i9rkl2rqpbnnxlgs20gmkj3nd0b2k8q55mjmpc2ybb84xwxjyfz"))

(define rust-winreg-0.10.1
  (crate-source "winreg" "0.10.1"
                "17c6h02z88ijjba02bnxi5k94q5cz490nf3njh9yypf8fbig9l40"))

(define rust-winreg-0.50.0
  (crate-source "winreg" "0.50.0"
                "1cddmp929k882mdh6i9f2as848f13qqna6czwsqzkh1pqnr5fkjj"))

(define rust-winsafe-0.0.19
  (crate-source "winsafe" "0.0.19"
                "0169xy9mjma8dys4m8v4x0xhw2gkbhv2v1wsbvcjl9bhnxxd2dfi"))

(define rust-winver-1.0.0
  (crate-source "winver" "1.0.0"
                "0cxbp7czv985rlca8j6q109b5gcl77lwqcm8l1szv0p2p5i723ly"))

(define rust-wiremock-0.6.5
  (crate-source "wiremock" "0.6.5"
                "0cahz2c4lwaw8f7g5d805wlqh824fjhaw8g588akr6sxn3gixnq8"))

(define rust-wit-bindgen-0.46.0
  (crate-source "wit-bindgen" "0.46.0"
                "0ngysw50gp2wrrfxbwgp6dhw1g6sckknsn3wm7l00vaf7n48aypi"
                #:snippet '(for-each delete-file (find-files "." "\\.(a|o|wasm)$"))))

(define rust-wit-bindgen-0.51.0
  (crate-source "wit-bindgen" "0.51.0"
                "19fazgch8sq5cvjv3ynhhfh5d5x08jq2pkw8jfb05vbcyqcr496p"
                #:snippet '(for-each delete-file (find-files "." "\\.(a|o|wasm)$"))))

(define rust-wit-bindgen-core-0.51.0
  (crate-source "wit-bindgen-core" "0.51.0"
                "1p2jszqsqbx8k7y8nwvxg65wqzxjm048ba5phaq8r9iy9ildwqga"))

(define rust-wit-bindgen-rt-0.39.0
  (crate-source "wit-bindgen-rt" "0.39.0"
                "1hd65pa5hp0nl664m94bg554h4zlhrzmkjsf6lsgsb7yc4734hkg"
                #:snippet '(for-each delete-file (find-files "." "\\.(a|o)$"))))

(define rust-wit-bindgen-rust-0.51.0
  (crate-source "wit-bindgen-rust" "0.51.0"
                "08bzn5fsvkb9x9wyvyx98qglknj2075xk1n7c5jxv15jykh6didp"))

(define rust-wit-bindgen-rust-macro-0.51.0
  (crate-source "wit-bindgen-rust-macro" "0.51.0"
                "0ymizapzv2id89igxsz2n587y2hlfypf6n8kyp68x976fzyrn3qc"))

(define rust-wit-component-0.244.0
  (crate-source "wit-component" "0.244.0"
                "1clwxgsgdns3zj2fqnrjcp8y5gazwfa1k0sy5cbk0fsmx4hflrlx"
                #:snippet '(delete-file "libdl.so")))

(define rust-wit-parser-0.244.0
  (crate-source "wit-parser" "0.244.0"
                "0dm7avvdxryxd5b02l0g5h6933z1cw5z0d4wynvq2cywq55srj7c"
                #:snippet '(delete-file-recursively "tests")))

(define rust-wmi-0.16.0
  (crate-source "wmi" "0.16.0"
                "09y0h73mw3lzkzzz3xbzb6jkxkincv06w88jv0adir7hfay8k4ax"))

(define rust-writeable-0.6.1
  (crate-source "writeable" "0.6.1"
                "1fx29zncvbrqzgz7li88vzdm8zvgwgwy2r9bnjqxya09pfwi0bza"))

(define rust-writeable-0.6.2
  (crate-source "writeable" "0.6.2"
                "1fg08y97n6vk7l0rnjggw3xyrii6dcqg54wqaxldrlk98zdy1pcy"))

(define rust-wyz-0.5.1
  (crate-source "wyz" "0.5.1"
                "1vdrfy7i2bznnzjdl9vvrzljvs4s3qm8bnlgqwln6a941gy61wq5"))

(define rust-x25519-dalek-2.0.1
  (crate-source "x25519-dalek" "2.0.1"
                "0xyjgqpsa0q6pprakdp58q1hy45rf8wnqqscgzx0gyw13hr6ir67"
                #:snippet '(for-each delete-file-recursively '("docs" "res"))))

(define rust-x509-cert-0.2.5
  (crate-source "x509-cert" "0.2.5"
                "155f42vm6m7phn8w7s2wmk9vli3ws45dqpk5z3jilw0a04syj08k"
                #:snippet '(delete-file-recursively "tests")))

(define rust-x509-parser-0.18.0
  (crate-source "x509-parser" "0.18.0"
                "09b45c4bxl9i2lgxbc64lqqk7qrw02ghgllqd09nanhi21ri6gpb"
                #:snippet '(delete-file-recursively "assets")))

(define rust-x509-tsp-0.1.0
  (crate-source "x509-tsp" "0.1.0"
                "1q8mij1iskb7vh2hgc84k1azz8jnvddc5ibsbc2hf5m26klyrkpm"))

(define rust-xattr-1.5.1
  (crate-source "xattr" "1.5.1"
                "0299mqwjfayn4g0aq156mc2myirw5bi2b8gqi6x85p2iff1ijfmg"))

(define rust-xattr-1.6.1
  (crate-source "xattr" "1.6.1"
                "0ml1mb43gqasawillql6b344m0zgq8mz0isi11wj8vbg43a5mr1j"))

(define rust-xdg-3.0.0
  (crate-source "xdg" "3.0.0"
                "1dc5jpkkylp7z54c4xwxzwxx1jb5cklwfjs5493k9y9d7wik7d1g"))

(define rust-xdg-home-1.3.0
  (crate-source "xdg-home" "1.3.0"
                "1xm122zz0wjc8p8cmchij0j9nw34hwncb39jc7dc0mgvb2rdl77c"))

(define rust-xkbcommon-0.7.0
  (crate-source "xkbcommon" "0.7.0"
                "07n9shhcls66wjvmk5pzqql46ipfdv7b8hbc384wgv9hk4jpv1hk"))

(define rust-xkeysym-0.2.1
  (crate-source "xkeysym" "0.2.1"
                "0mksx670cszyd7jln6s7dhkw11hdfv7blwwr3isq98k22ljh1k5r"))

(define rust-xmlparser-0.13.6
  (crate-source "xmlparser" "0.13.6"
                "1r796g21c70p983ax0j6rmhzmalg4rhx61mvd4farxdhfyvy1zk6"))

(define rust-xmlwriter-0.1.0
  (crate-source "xmlwriter" "0.1.0"
                "1fg0ldmkgiis6hnxpi1c9gy7v23y0lpi824bp8yp12fi3r82lypc"))

(define rust-xx-2.5.1
  (crate-source "xx" "2.5.1"
                "1dgrkf54nbmvcw5rrk5b12m9i8d5dzvc86jzvwbk805ssjhp98c2"))

(define rust-xxhash-rust-0.8.15
  (crate-source "xxhash-rust" "0.8.15"
                "1lrmffpn45d967afw7f1p300rsx7ill66irrskxpcm1p41a0rlpx"))

(define rust-xz2-0.1.7
  (crate-source "xz2" "0.1.7"
                "1qk7nzpblizvayyq4xzi4b0zacmmbqr6vb9fc0v1avyp17f4931q"))

(define rust-y4m-0.8.0
  (crate-source "y4m" "0.8.0"
                "0j24y2zf60lpxwd7kyg737hqfyqx16y32s0fjyi6fax6w4hlnnks"
                #:snippet '(delete-file-recursively "scripts")))

(define rust-yaml-rust-0.4.5
  (crate-source "yaml-rust" "0.4.5"
                "118wbqrr4n6wgk5rjjnlrdlahawlxc1bdsx146mwk8f79in97han"))

(define rust-yaml-rust2-0.10.4
  (crate-source "yaml-rust2" "0.10.4"
                "1n8yc8biqq4ffkpaycxqa3kr0avzg09jw19xg7c9cm24kh1ylqi4"))

(define rust-yansi-1.0.1
  (crate-source "yansi" "1.0.1"
                "0jdh55jyv0dpd38ij4qh60zglbw9aa8wafqai6m0wa7xaxk3mrfg"
                #:snippet '(delete-file-recursively ".github")))

(define rust-yazi-prebuilt-0.1.0
  ;; TODO REVIEW: Check bundled sources.
  (crate-source "yazi-prebuilt" "0.1.0"
                "162zxpkifpfxx0ilg8a0ya3wwfbl3cdp0wnzzkfiar6z2s8js8rk"))

(define rust-yoke-0.8.0
  (crate-source "yoke" "0.8.0"
                "1k4mfr48vgi7wh066y11b7v1ilakghlnlhw9snzz8vi2p00vnhaz"))

(define rust-yoke-0.8.1
  (crate-source "yoke" "0.8.1"
                "0m29dm0bf5iakxgma0bj6dbmc3b8qi9b1vaw9sa76kdqmz3fbmkj"))

(define rust-yoke-derive-0.8.0
  (crate-source "yoke-derive" "0.8.0"
                "1dha5jrjz9jaq8kmxq1aag86b98zbnm9lyjrihy5sv716sbkrniq"))

(define rust-yoke-derive-0.8.1
  (crate-source "yoke-derive" "0.8.1"
                "0pbyja133jnng4mrhimzdq4a0y26421g734ybgz8wsgbfhl0andn"))

(define rust-zbus-4.4.0
  (crate-source "zbus" "4.4.0"
                "09f7916lp7haxv1y5zgcg99ny15whi6dn3waf1afcafxx8mh35xv"))

(define rust-zbus-5.13.2
  (crate-source "zbus" "5.13.2"
                "1ldxqkwy577n7w5ss3lshg9adpyji3vvllj61jr3xahagaczzzhv"))

(define rust-zbus-5.14.0
  (crate-source "zbus" "5.14.0"
                "1g305kwnw9f420c6m10i40cjdjm2s31ddpngac5a8hrrpmfzk0na"))

(define rust-zbus-5.8.0
  (crate-source "zbus" "5.8.0"
                "0paigs5x5rf45kk5nfz2d61cs4snhnbjf0bnhacg1rn7igllazsr"))

(define rust-zbus-macros-4.4.0
  (crate-source "zbus_macros" "4.4.0"
                "0glqn6ddgv4ra734p343a41rrxb0phy1v13dljzhpsc1f10bjz96"))

(define rust-zbus-macros-5.13.2
  (crate-source "zbus_macros" "5.13.2"
                "1wa6z2gzpzna0mww9jj9db9cq573g914ix6y2ddyxzp8vf85mg8b"))

(define rust-zbus-macros-5.14.0
  (crate-source "zbus_macros" "5.14.0"
                "08ljsjl1zhpzdf7hx37yaifi14rvysj354bfqjrc9al4drhpjzl9"))

(define rust-zbus-macros-5.8.0
  (crate-source "zbus_macros" "5.8.0"
                "1hk271lp6kx8gnc8q7i7mna863pk409cv2dik1xdknfd9phy9j75"))

(define rust-zbus-names-3.0.0
  (crate-source "zbus_names" "3.0.0"
                "0v1f0ajwafj47bf11yp0xdgp26r93lslr9nb2v6624h2gppiz6sb"))

(define rust-zbus-names-4.2.0
  (crate-source "zbus_names" "4.2.0"
                "15ybdd6zic7simi9wjg0ywrxfq4sxg3z0wiyysadps3cpxj8xrkv"))

(define rust-zbus-names-4.3.1
  (crate-source "zbus_names" "4.3.1"
                "03y5f8xwzmk4y5wb4g95a1hl48mxlmhcbwqz62mrnqbqbdnszn7z"))

(define rust-zerocopy-0.7.35
  (crate-source "zerocopy" "0.7.35"
                "1w36q7b9il2flg0qskapgi9ymgg7p985vniqd09vi0mwib8lz6qv"))

(define rust-zerocopy-0.8.26
  (crate-source "zerocopy" "0.8.26"
                "0bvsj0qzq26zc6nlrm3z10ihvjspyngs7n0jw1fz031i7h6xsf8h"))

(define rust-zerocopy-0.8.30
  (crate-source "zerocopy" "0.8.30"
                "0p063618ffkgnf1p7sb58mlprx1ll95vn5pgbyra5s5g8k4pka2f"))

(define rust-zerocopy-0.8.31
  (crate-source "zerocopy" "0.8.31"
                "1hwqn8f0zd8h1a7qz2hxym4iaqyzk8kdxgalllydn2i5p6cfqx7x"))

(define rust-zerocopy-0.8.37
  (crate-source "zerocopy" "0.8.37"
                "1b4n76hghgg0qhphh7clbqsay3k538lkysdiqlcx6nk8y00cymkl"))

(define rust-zerocopy-0.8.39
  (crate-source "zerocopy" "0.8.39"
                "0jmf1iqns5sq07k3dscsgyc706pycar67rrq4j9nrnzacgb3avfv"))

(define rust-zerocopy-0.8.40
  (crate-source "zerocopy" "0.8.40"
                "1r9j2mlb54q1l9pgall3mk0gg6cprhdncvbbgsgxnxmmj3jcd2d7"))

(define rust-zerocopy-0.8.48
  (crate-source "zerocopy" "0.8.48"
                "1sb8plax8jbrsng1jdval7bdhk7hhrx40dz3hwh074k6knzkgm7f"))

(define rust-zerocopy-derive-0.7.35
  (crate-source "zerocopy-derive" "0.7.35"
                "0gnf2ap2y92nwdalzz3x7142f2b83sni66l39vxp2ijd6j080kzs"))

(define rust-zerocopy-derive-0.8.26
  (crate-source "zerocopy-derive" "0.8.26"
                "10aiywi5qkha0mpsnb1zjwi44wl2rhdncaf3ykbp4i9nqm65pkwy"))

(define rust-zerocopy-derive-0.8.30
  (crate-source "zerocopy-derive" "0.8.30"
                "1x9l3xy9xay4pc4wp8rb4znhl0xi9i2894wfviq0y16n0jlmm5fg"))

(define rust-zerocopy-derive-0.8.31
  (crate-source "zerocopy-derive" "0.8.31"
                "0sjw20qqxbax8z8k9ifcmwjjlljjddpm0nmvih9zap7lzl4x5a6q"))

(define rust-zerocopy-derive-0.8.37
  (crate-source "zerocopy-derive" "0.8.37"
                "181pbqv1g8b9d9y84q3bsvi1jmvrbv0vr7nn35zdn591pwmp4a0k"))

(define rust-zerocopy-derive-0.8.39
  (crate-source "zerocopy-derive" "0.8.39"
                "05z5yfq0mx3xdqadrgq5sd4d03nl82d9r0vp1qchaip9d4qws8j1"))

(define rust-zerocopy-derive-0.8.40
  (crate-source "zerocopy-derive" "0.8.40"
                "0lsrhg5nvf0c40z644a014l2nrvh7xw0ff3i9744k9vif2d4hp7n"))

(define rust-zerocopy-derive-0.8.48
  (crate-source "zerocopy-derive" "0.8.48"
                "1m5s0g92cxggqc74j83k1priz24k3z93sj5gadppd20p9c4cvqvh"))

(define rust-zerofrom-0.1.6
  (crate-source "zerofrom" "0.1.6"
                "19dyky67zkjichsb7ykhv0aqws3q0jfvzww76l66c19y6gh45k2h"))

(define rust-zerofrom-derive-0.1.6
  (crate-source "zerofrom-derive" "0.1.6"
                "00l5niw7c1b0lf1vhvajpjmcnbdp2vn96jg4nmkhq2db0rp5s7np"))

(define rust-zeroize-1.8.1
  (crate-source "zeroize" "1.8.1"
                "1pjdrmjwmszpxfd7r860jx54cyk94qk59x13sc307cvr5256glyf"))

(define rust-zeroize-1.8.2
  (crate-source "zeroize" "1.8.2"
                "1l48zxgcv34d7kjskr610zqsm6j2b4fcr2vfh9jm9j1jgvk58wdr"))

(define rust-zeroize-derive-1.4.2
  (crate-source "zeroize_derive" "1.4.2"
                "0sczjlqjdmrp3wn62g7mw6p438c9j4jgp2f9zamd56991mdycdnf"))

(define rust-zeroize-derive-1.4.3
  (crate-source "zeroize_derive" "1.4.3"
                "0bl5vd1lz27p4z336nximg5wrlw5j7jc8fxh7iv6r1wrhhav99c5"))

(define rust-zerotrie-0.2.2
  (crate-source "zerotrie" "0.2.2"
                "15gmka7vw5k0d24s0vxgymr2j6zn2iwl12wpmpnpjgsqg3abpw1n"))

(define rust-zerotrie-0.2.3
  (crate-source "zerotrie" "0.2.3"
                "0lbqznlqazmrwwzslw0ci7p3pqxykrbfhq29npj0gmb2amxc2n9a"))

(define rust-zerovec-0.11.2
  (crate-source "zerovec" "0.11.2"
                "0a2457fmz39k9vrrj3rm82q5ykdhgxgbwfz2r6fa6nq11q4fn1aa"))

(define rust-zerovec-0.11.5
  (crate-source "zerovec" "0.11.5"
                "00m0p47k2g9mkv505hky5xh3r6ps7v8qc0dy4pspg542jj972a3c"))

(define rust-zerovec-derive-0.11.1
  (crate-source "zerovec-derive" "0.11.1"
                "13zms8hj7vzpfswypwggyfr4ckmyc7v3di49pmj8r1qcz9z275jv"))

(define rust-zerovec-derive-0.11.2
  (crate-source "zerovec-derive" "0.11.2"
                "1wsig4h5j7a1scd5hrlnragnazjny9qjc44hancb6p6a76ay7p7a"))

(define rust-zip-2.2.0
  (crate-source "zip" "2.2.0"
                "151lrzswjkhwzlr6dkmgbi4s51sa8dr496n6mwiswms0xa444pnw"))

(define rust-zip-2.4.2
  (crate-source "zip" "2.4.2"
                "0l5s7sycj0w42hnkmj6vnrzcp3dn4smffg06a8f5my08x4j67gps"))

(define rust-zip-3.0.0
  (crate-source "zip" "3.0.0"
                "024kvq5znpyaqggfkz2807h43m23dww1r53zc1gi1l1fa098hn8j"))

(define rust-zip-6.0.0
  (crate-source "zip" "6.0.0"
                "12qn4kxpvgqs07z5hfzpj1cp1njczgvwjxl5n04nrpkgqg3haapb"))

(define rust-zip-7.2.0
  (crate-source "zip" "7.2.0"
                "1q1dy2z9wl36ify50278pcx5hcp2bh8ikvy2271m01iaqbpk6bn4"))

(define rust-zipsign-api-0.1.5
  (crate-source "zipsign-api" "0.1.5"
                "1h20rb71gcidgjclw19nz0hfb0dyk8v6vlddcnkxknrcz0zhd9nv"))

(define rust-zlib-rs-0.5.1
  (crate-source "zlib-rs" "0.5.1"
                "12nvshiq19nd4ksn3453ym9p0kcqf0hpaq301p2iyx9ljzxdjsv2"
                #:snippet '(delete-file-recursively "src/deflate/test-data")))

(define rust-zlib-rs-0.5.5
  (crate-source "zlib-rs" "0.5.5"
                "1lxa1hf3bs8ip15jq8i8h9wdaaahcgxlzxvsj2vc5qmaa7fhx6a0"
                #:snippet '(delete-file-recursively "src/deflate/test-data")))

(define rust-zlib-rs-0.6.2
  (crate-source "zlib-rs" "0.6.2"
                "1j1nf9nmmx9wcwf0mn22smpam7wb28sdz6fw6v8pwcq7227c8if7"
                #:snippet '(delete-file-recursively "src/deflate/test-data")))

(define rust-zmij-1.0.18
  (crate-source "zmij" "1.0.18"
                "0522yrc7zzvhpvik8r0kg07c2hcjj87hwkd7d5yrhxhz5jnghrhr"))

(define rust-zmij-1.0.19
  (crate-source "zmij" "1.0.19"
                "0i9lpsfa4sgq52dnrli9z3sc2rllwawyc6jp6x38jf4hma65zw1z"))

(define rust-zmij-1.0.21
  (crate-source "zmij" "1.0.21"
                "1amb5i6gz7yjb0dnmz5y669674pqmwbj44p4yfxfv2ncgvk8x15q"))

(define rust-zopfli-0.8.1
  (crate-source "zopfli" "0.8.1"
                "0ip9azz9ldk19m0m1hdppz3n5zcz0cywbg1vx59g4p5c3cwry0g5"))

(define rust-zopfli-0.8.2
  (crate-source "zopfli" "0.8.2"
                "1mqc2np2l47l9r1qkdm41ykgsp6m096z3ipchi4ws17m0pj5xz7d"))

(define rust-zopfli-0.8.3
  (crate-source "zopfli" "0.8.3"
                "0jaj5dyh3mks0805h4ldrsh5pwq4i2jc9dc9zwjm91k3gmwxhp7h"))

(define rust-zstd-0.13.2
  (crate-source "zstd" "0.13.2"
                "1ygkr6wspm9clbp7ykyl0rv69cfsf9q4lic9wcqiwn34lrwbgwpw"))

(define rust-zstd-0.13.3
  (crate-source "zstd" "0.13.3"
                "12n0h4w9l526li7jl972rxpyf012jw3nwmji2qbjghv9ll8y67p9"))

(define rust-zstd-safe-7.2.1
  (crate-source "zstd-safe" "7.2.1"
                "0nch85m5cr493y26yvndm6a8j6sd9mxpr2awrim3dslcnr6sp8sl"))

(define rust-zstd-safe-7.2.4
  (crate-source "zstd-safe" "7.2.4"
                "179vxmkzhpz6cq6mfzvgwc99bpgllkr6lwxq7ylh5dmby3aw8jcg"))

(define rust-zstd-sys-2.0.13+zstd.1.5.6
  (crate-source "zstd-sys" "2.0.13+zstd.1.5.6"
                "1almbackh06am0d2kc4a089n3al91jg3ahgg9kcrg3zfrwhhzzrq"
                #:snippet '(delete-file-recursively "zstd")))

(define rust-zstd-sys-2.0.15+zstd.1.5.7
  (crate-source "zstd-sys" "2.0.15+zstd.1.5.7"
                "0dx2l7dyw1p7x7g3p1pfd25ip36hr22hvmgixm6cgl4pvlyii0gb"
                #:snippet '(delete-file-recursively "zstd")))

(define rust-zstd-sys-2.0.16+zstd.1.5.7
  (crate-source "zstd-sys" "2.0.16+zstd.1.5.7"
                "0j1pd2iaqpvaxlgqmmijj68wma7xwdv9grrr63j873yw5ay9xqci"
                #:snippet '(delete-file-recursively "zstd")))

(define rust-zune-core-0.4.12
  (crate-source "zune-core" "0.4.12"
                "0jj1ra86klzlcj9aha9als9d1dzs7pqv3azs1j3n96822wn3lhiz"))

(define rust-zune-core-0.5.0
  (crate-source "zune-core" "0.5.0"
                "0wr7kmnrxz0fzl7lqr5hi10fw0pwsraf4i1ivwaxfpzh42c7s7qi"))

(define rust-zune-core-0.5.1
  (crate-source "zune-core" "0.5.1"
                "1ya0zdqxlr5v57791j7bvm408ri2cfx81a4v6z85f560yw3hi2nb"))

(define rust-zune-inflate-0.2.54
  (crate-source "zune-inflate" "0.2.54"
                "00kg24jh3zqa3i6rg6yksnb71bch9yi1casqydl00s7nw8pk7avk"))

(define rust-zune-jpeg-0.4.21
  (crate-source "zune-jpeg" "0.4.21"
                "04r7g6y9jp7d4c9bq23rz3gwzlr1dsl7vdk4yly35bc4jf52rki9"))

(define rust-zune-jpeg-0.5.12
  (crate-source "zune-jpeg" "0.5.12"
                "1zipxj775zwgnvarcx66w7x688f3v6wgsb0whgihkirlyv79w3j1"))

(define rust-zune-jpeg-0.5.7
  (crate-source "zune-jpeg" "0.5.7"
                "0a1zlqyzlyq7b5dhx4ipqry20c0bq5flqa9gbkimyz8fkdr1bnai"))

(define rust-zune-jpeg-0.5.8
  (crate-source "zune-jpeg" "0.5.8"
                "1m9pv9qs6m6mxm8gvba37d5j98cvn85wd9pkyvb9pgv8jrlfwnp3"))

(define rust-zvariant-4.2.0
  (crate-source "zvariant" "4.2.0"
                "1zl1ika7zd9bxkd0bqc78h9bykvk6xc98965iz1p3i51p452k110"))

(define rust-zvariant-5.10.0
  (crate-source "zvariant" "5.10.0"
                "02sls8pi570z1wssl150413x0mcwqhi9ywlliqsbwfwh46djj22p"))

(define rust-zvariant-5.6.0
  (crate-source "zvariant" "5.6.0"
                "0vvfrarv330xgvqiwr3ycynfv91qa4mif527v2mid4ikpf03c6yr"))

(define rust-zvariant-5.9.2
  (crate-source "zvariant" "5.9.2"
                "1i1jn8lvsj79lnfyw21lrsimg2jj0gfj6w6wglrm2y8cyks4xdk8"))

(define rust-zvariant-derive-4.2.0
  (crate-source "zvariant_derive" "4.2.0"
                "0jf408h0s83krxwm7wl62fnssin1kcklmb1bcn83ls6sddabmqkk"))

(define rust-zvariant-derive-5.10.0
  (crate-source "zvariant_derive" "5.10.0"
                "0b3mh0kzf6sz7vd5j9gimq86awjcigddh26cz5b6di79xc9b0nav"))

(define rust-zvariant-derive-5.6.0
  (crate-source "zvariant_derive" "5.6.0"
                "0262vcpb64xhbxw8gz20k6av88yxmj9dgrgvzzdshng43d86i31s"))

(define rust-zvariant-derive-5.9.2
  (crate-source "zvariant_derive" "5.9.2"
                "0p21bv2kzphhcc71597ya3b0m8hr6wyw2adrqqnbbbxpbsbmska8"))

(define rust-zvariant-utils-2.1.0
  (crate-source "zvariant_utils" "2.1.0"
                "0h43h3jcw8rmjr390rdqnhkb9nn3913pgkvb75am1frxrkvwy6y5"))

(define rust-zvariant-utils-3.2.0
  (crate-source "zvariant_utils" "3.2.0"
                "0d7wllndiv7vwgapmji3q9sxmzbaqfdxjwkqnx9vbmz58gpdyvp1"))

(define rust-zvariant-utils-3.3.0
  (crate-source "zvariant_utils" "3.3.0"
                "1sf5i71in36gc08jhak83pprnkam8gk936cqlq9hzx7q9sk26p7p"))

(define ssss-separator 'end-of-crates)

;;;
;;; Cargo inputs.
;;;

(define-cargo-inputs lookup-cargo-inputs
                     (bandwhich =>
                                (list rust-addr2line-0.24.2
                                      rust-adler2-2.0.0
                                      rust-aes-0.8.4
                                      rust-aho-corasick-1.1.3
                                      rust-allocator-api2-0.2.18
                                      rust-android-tzdata-0.1.1
                                      rust-android-system-properties-0.1.5
                                      rust-anstream-0.6.15
                                      rust-anstyle-1.0.8
                                      rust-anstyle-parse-0.2.5
                                      rust-anstyle-query-1.1.1
                                      rust-anstyle-wincon-3.0.4
                                      rust-anyhow-1.0.89
                                      rust-arbitrary-1.3.2
                                      rust-async-trait-0.1.83
                                      rust-autocfg-1.4.0
                                      rust-backtrace-0.3.74
                                      rust-bitflags-1.3.2
                                      rust-bitflags-2.6.0
                                      rust-block-buffer-0.10.4
                                      rust-bumpalo-3.16.0
                                      rust-byteorder-1.5.0
                                      rust-bytes-1.7.2
                                      rust-bzip2-0.4.4
                                      rust-bzip2-sys-0.1.11+1.0.8
                                      rust-cassowary-0.3.0
                                      rust-castaway-0.2.3
                                      rust-cc-1.1.28
                                      rust-cfg-if-1.0.0
                                      rust-chrono-0.4.38
                                      rust-cipher-0.4.4
                                      rust-clap-4.5.19
                                      rust-clap-verbosity-flag-2.2.2
                                      rust-clap-builder-4.5.19
                                      rust-clap-complete-4.5.32
                                      rust-clap-derive-4.5.18
                                      rust-clap-lex-0.7.2
                                      rust-clap-mangen-0.2.23
                                      rust-colorchoice-1.0.2
                                      rust-compact-str-0.8.0
                                      rust-console-0.15.8
                                      rust-constant-time-eq-0.3.1
                                      rust-core-foundation-0.9.4
                                      rust-core-foundation-sys-0.8.7
                                      rust-cpufeatures-0.2.14
                                      rust-crc-3.2.1
                                      rust-crc-catalog-2.4.0
                                      rust-crc32fast-1.4.2
                                      rust-crossbeam-deque-0.8.5
                                      rust-crossbeam-epoch-0.9.18
                                      rust-crossbeam-utils-0.8.20
                                      rust-crossterm-0.28.1
                                      rust-crossterm-winapi-0.9.1
                                      rust-crypto-common-0.1.6
                                      rust-data-encoding-2.6.0
                                      rust-deflate64-0.1.9
                                      rust-deranged-0.3.11
                                      rust-derivative-2.2.0
                                      rust-derive-new-0.5.9
                                      rust-derive-arbitrary-1.3.2
                                      rust-digest-0.10.7
                                      rust-displaydoc-0.2.5
                                      rust-either-1.13.0
                                      rust-encode-unicode-0.3.6
                                      rust-enum-as-inner-0.6.1
                                      rust-equivalent-1.0.1
                                      rust-errno-0.3.9
                                      rust-fastrand-2.1.1
                                      rust-flate2-1.0.34
                                      rust-foldhash-0.1.3
                                      rust-foreign-types-0.3.2
                                      rust-foreign-types-shared-0.1.1
                                      rust-form-urlencoded-1.2.1
                                      rust-futures-0.3.31
                                      rust-futures-channel-0.3.31
                                      rust-futures-core-0.3.31
                                      rust-futures-executor-0.3.31
                                      rust-futures-io-0.3.31
                                      rust-futures-macro-0.3.31
                                      rust-futures-sink-0.3.31
                                      rust-futures-task-0.3.31
                                      rust-futures-timer-3.0.3
                                      rust-futures-util-0.3.31
                                      rust-generic-array-0.14.7
                                      rust-getrandom-0.2.15
                                      rust-gimli-0.31.1
                                      rust-glob-0.3.1
                                      rust-hashbrown-0.15.0
                                      rust-heck-0.5.0
                                      rust-hermit-abi-0.3.9
                                      rust-hex-0.4.3
                                      rust-hmac-0.12.1
                                      rust-hostname-0.3.1
                                      rust-http-req-0.12.0
                                      rust-iana-time-zone-0.1.61
                                      rust-iana-time-zone-haiku-0.1.2
                                      rust-idna-0.4.0
                                      rust-idna-0.5.0
                                      rust-indexmap-2.6.0
                                      rust-inout-0.1.3
                                      rust-insta-1.40.0
                                      rust-instability-0.3.2
                                      rust-ipconfig-0.3.2
                                      rust-ipnet-2.10.1
                                      rust-ipnetwork-0.20.0
                                      rust-is-terminal-polyfill-1.70.1
                                      rust-itertools-0.13.0
                                      rust-itoa-1.0.11
                                      rust-jobserver-0.1.32
                                      rust-js-sys-0.3.70
                                      rust-lazy-static-1.5.0
                                      rust-libc-0.2.159
                                      rust-linked-hash-map-0.5.6
                                      rust-linux-raw-sys-0.4.14
                                      rust-lock-api-0.4.12
                                      rust-lockfree-object-pool-0.1.6
                                      rust-log-0.4.22
                                      rust-lru-0.12.5
                                      rust-lru-cache-0.1.2
                                      rust-lzma-rs-0.3.0
                                      rust-match-cfg-0.1.0
                                      rust-memchr-2.7.4
                                      rust-miniz-oxide-0.8.0
                                      rust-mio-1.0.2
                                      rust-native-tls-0.2.12
                                      rust-netstat2-0.9.1
                                      rust-no-std-net-0.6.0
                                      rust-ntapi-0.4.1
                                      rust-num-conv-0.1.0
                                      rust-num-derive-0.3.3
                                      rust-num-traits-0.2.19
                                      rust-num-threads-0.1.7
                                      rust-object-0.36.5
                                      rust-once-cell-1.20.2
                                      rust-openssl-0.10.66
                                      rust-openssl-macros-0.1.1
                                      rust-openssl-probe-0.1.5
                                      rust-openssl-sys-0.9.103
                                      rust-packet-builder-0.7.0.bf5a89b
                                      rust-parking-lot-0.12.3
                                      rust-parking-lot-core-0.9.10
                                      rust-paste-1.0.15
                                      rust-pbkdf2-0.12.2
                                      rust-percent-encoding-2.3.1
                                      rust-pin-project-lite-0.2.14
                                      rust-pin-utils-0.1.0
                                      rust-pkg-config-0.3.31
                                      rust-pnet-0.34.0
                                      rust-pnet-base-0.34.0
                                      rust-pnet-datalink-0.34.0
                                      rust-pnet-macros-0.34.0
                                      rust-pnet-macros-support-0.34.0
                                      rust-pnet-packet-0.34.0
                                      rust-pnet-sys-0.34.0
                                      rust-pnet-transport-0.34.0
                                      rust-powerfmt-0.2.0
                                      rust-ppv-lite86-0.2.20
                                      rust-proc-macro-crate-3.2.0
                                      rust-proc-macro2-1.0.87
                                      rust-procfs-0.17.0
                                      rust-procfs-core-0.17.0
                                      rust-quick-error-1.2.3
                                      rust-quote-1.0.37
                                      rust-rand-0.8.5
                                      rust-rand-chacha-0.3.1
                                      rust-rand-core-0.6.4
                                      rust-ratatui-0.28.1
                                      rust-rayon-1.10.0
                                      rust-rayon-core-1.12.1
                                      rust-redox-syscall-0.5.7
                                      rust-regex-1.11.0
                                      rust-regex-automata-0.4.8
                                      rust-regex-syntax-0.8.5
                                      rust-relative-path-1.9.3
                                      rust-resolv-conf-0.7.0
                                      rust-roff-0.2.2
                                      rust-rstest-0.23.0
                                      rust-rstest-macros-0.23.0
                                      rust-rustc-demangle-0.1.24
                                      rust-rustc-version-0.4.1
                                      rust-rustix-0.38.37
                                      rust-rustversion-1.0.17
                                      rust-ryu-1.0.18
                                      rust-schannel-0.1.26
                                      rust-scopeguard-1.2.0
                                      rust-security-framework-2.11.1
                                      rust-security-framework-sys-2.12.0
                                      rust-semver-1.0.23
                                      rust-serde-1.0.210
                                      rust-serde-derive-1.0.210
                                      rust-sha1-0.10.6
                                      rust-shlex-1.3.0
                                      rust-signal-hook-0.3.17
                                      rust-signal-hook-mio-0.2.4
                                      rust-signal-hook-registry-1.4.2
                                      rust-simd-adler32-0.3.7
                                      rust-similar-2.6.0
                                      rust-simplelog-0.12.2
                                      rust-slab-0.4.9
                                      rust-smallvec-1.13.2
                                      rust-socket2-0.5.7
                                      rust-static-assertions-1.1.0
                                      rust-strsim-0.11.1
                                      rust-strum-0.26.3
                                      rust-strum-macros-0.26.4
                                      rust-subtle-2.6.1
                                      rust-syn-1.0.109
                                      rust-syn-2.0.79
                                      rust-sysinfo-0.32.0
                                      rust-tempfile-3.13.0
                                      rust-termcolor-1.4.1
                                      rust-thiserror-1.0.64
                                      rust-thiserror-impl-1.0.64
                                      rust-time-0.3.36
                                      rust-time-core-0.1.2
                                      rust-time-macros-0.2.18
                                      rust-tinyvec-1.8.0
                                      rust-tinyvec-macros-0.1.1
                                      rust-tokio-1.40.0
                                      rust-toml-datetime-0.6.8
                                      rust-toml-edit-0.22.22
                                      rust-tracing-0.1.40
                                      rust-tracing-attributes-0.1.27
                                      rust-tracing-core-0.1.32
                                      rust-trust-dns-proto-0.23.2
                                      rust-trust-dns-resolver-0.23.2
                                      rust-typenum-1.17.0
                                      rust-unicase-2.7.0
                                      rust-unicode-bidi-0.3.17
                                      rust-unicode-ident-1.0.13
                                      rust-unicode-normalization-0.1.24
                                      rust-unicode-segmentation-1.12.0
                                      rust-unicode-truncate-1.1.0
                                      rust-unicode-width-0.1.14
                                      rust-unicode-width-0.2.0
                                      rust-url-2.5.2
                                      rust-utf8parse-0.2.2
                                      rust-vcpkg-0.2.15
                                      rust-version-check-0.9.5
                                      rust-wasi-0.11.0+wasi-snapshot-preview1
                                      rust-wasm-bindgen-0.2.93
                                      rust-wasm-bindgen-backend-0.2.93
                                      rust-wasm-bindgen-macro-0.2.93
                                      rust-wasm-bindgen-macro-support-0.2.93
                                      rust-wasm-bindgen-shared-0.2.93
                                      rust-widestring-1.1.0
                                      rust-winapi-0.3.9
                                      rust-winapi-i686-pc-windows-gnu-0.4.0
                                      rust-winapi-util-0.1.9
                                      rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                      rust-windows-0.57.0
                                      rust-windows-core-0.52.0
                                      rust-windows-core-0.57.0
                                      rust-windows-implement-0.57.0
                                      rust-windows-interface-0.57.0
                                      rust-windows-result-0.1.2
                                      rust-windows-sys-0.48.0
                                      rust-windows-sys-0.52.0
                                      rust-windows-sys-0.59.0
                                      rust-windows-targets-0.48.5
                                      rust-windows-targets-0.52.6
                                      rust-windows-aarch64-gnullvm-0.48.5
                                      rust-windows-aarch64-gnullvm-0.52.6
                                      rust-windows-aarch64-msvc-0.48.5
                                      rust-windows-aarch64-msvc-0.52.6
                                      rust-windows-i686-gnu-0.48.5
                                      rust-windows-i686-gnu-0.52.6
                                      rust-windows-i686-gnullvm-0.52.6
                                      rust-windows-i686-msvc-0.48.5
                                      rust-windows-i686-msvc-0.52.6
                                      rust-windows-x86-64-gnu-0.48.5
                                      rust-windows-x86-64-gnu-0.52.6
                                      rust-windows-x86-64-gnullvm-0.48.5
                                      rust-windows-x86-64-gnullvm-0.52.6
                                      rust-windows-x86-64-msvc-0.48.5
                                      rust-windows-x86-64-msvc-0.52.6
                                      rust-winnow-0.6.20
                                      rust-winreg-0.50.0
                                      rust-zerocopy-0.7.35
                                      rust-zerocopy-derive-0.7.35
                                      rust-zeroize-1.8.1
                                      rust-zeroize-derive-1.4.2
                                      rust-zip-2.2.0
                                      rust-zopfli-0.8.1
                                      rust-zstd-0.13.2
                                      rust-zstd-safe-7.2.1
                                      rust-zstd-sys-2.0.13+zstd.1.5.6))
                     (helix-steel =>
                                  (list rust-abi-stable-0.11.3
                                   rust-abi-stable-derive-0.11.3
                                   rust-abi-stable-shared-0.11.0
                                   rust-ahash-0.8.12
                                   rust-aho-corasick-1.1.4
                                   rust-allocator-api2-0.2.21
                                   rust-android-system-properties-0.1.5
                                   rust-anyhow-1.0.102
                                   rust-anymap3-1.0.1
                                   rust-arc-swap-1.8.2
                                   rust-arrayvec-0.5.2
                                   rust-arrayvec-0.7.6
                                   rust-as-derive-utils-0.11.0
                                   rust-async-ffi-0.5.0
                                   rust-autocfg-1.5.0
                                   rust-bigdecimal-0.4.10
                                   rust-bincode-1.3.3
                                   rust-bitflags-2.11.0
                                   rust-bitmaps-2.1.0
                                   rust-bitmaps-3.2.1
                                   rust-block-buffer-0.10.4
                                   rust-bstr-1.12.1
                                   rust-bumpalo-3.20.2
                                   rust-bytemuck-1.25.0
                                   rust-byteorder-1.5.0
                                   rust-bytes-1.11.1
                                   rust-cassowary-0.3.0
                                   rust-castaway-0.2.4
                                   rust-cc-1.2.56
                                   rust-cfg-if-1.0.4
                                   rust-chardetng-0.1.17
                                   rust-chrono-0.4.44
                                   rust-clipboard-win-5.4.1
                                   rust-clru-0.6.2
                                   rust-codegen-0.2.0
                                   rust-codespan-reporting-0.11.1
                                   rust-compact-str-0.8.1
                                   rust-concurrent-queue-2.5.0
                                   rust-const-panic-0.2.15
                                   rust-content-inspector-0.2.4
                                   rust-convert-case-0.10.0
                                   rust-coolor-1.1.0
                                   rust-core-foundation-sys-0.8.7
                                   rust-core-extensions-1.5.4
                                   rust-core-extensions-proc-macros-1.5.4
                                   rust-cpufeatures-0.2.17
                                   rust-crc32fast-1.5.0
                                   rust-crokey-1.4.0
                                   rust-crokey-proc-macros-1.4.0
                                   rust-crossbeam-0.8.4
                                   rust-crossbeam-channel-0.5.15
                                   rust-crossbeam-deque-0.8.6
                                   rust-crossbeam-epoch-0.9.18
                                   rust-crossbeam-queue-0.3.12
                                   rust-crossbeam-utils-0.8.21
                                   rust-crossterm-0.28.1
                                   rust-crossterm-0.29.0
                                   rust-crossterm-winapi-0.9.1
                                   rust-crypto-common-0.1.7
                                   rust-dashmap-6.1.0
                                   rust-derive-more-2.1.1
                                   rust-derive-more-impl-2.1.1
                                   rust-digest-0.10.7
                                   rust-displaydoc-0.2.5
                                   rust-document-features-0.2.12
                                   rust-dunce-1.0.5
                                   rust-either-1.15.0
                                   rust-encoding-rs-0.8.35
                                   rust-encoding-rs-io-0.1.7
                                   rust-env-home-0.1.0
                                   rust-equivalent-1.0.2
                                   rust-errno-0.3.14
                                   rust-error-code-3.3.2
                                   rust-etcetera-0.11.0
                                   rust-faster-hex-0.10.0
                                   rust-fastrand-2.3.0
                                   rust-faststr-0.2.34
                                   rust-fern-0.7.1
                                   rust-filetime-0.2.27
                                   rust-find-msvc-tools-0.1.9
                                   rust-fnv-1.0.7
                                   rust-foldhash-0.1.5
                                   rust-foldhash-0.2.0
                                   rust-form-urlencoded-1.2.2
                                   rust-futures-core-0.3.32
                                   rust-futures-executor-0.3.32
                                   rust-futures-macro-0.3.32
                                   rust-futures-task-0.3.32
                                   rust-futures-util-0.3.32
                                   rust-generational-arena-0.2.9
                                   rust-generic-array-0.14.7
                                   rust-generic-singleton-0.5.1
                                   rust-getrandom-0.3.4
                                   rust-getrandom-0.4.1
                                   rust-gix-0.79.0
                                   rust-gix-actor-0.39.0
                                   rust-gix-attributes-0.30.1
                                   rust-gix-bitmap-0.2.16
                                   rust-gix-chunk-0.6.0
                                   rust-gix-command-0.7.1
                                   rust-gix-commitgraph-0.33.0
                                   rust-gix-config-0.52.0
                                   rust-gix-config-value-0.17.1
                                   rust-gix-date-0.14.0
                                   rust-gix-diff-0.59.0
                                   rust-gix-dir-0.21.0
                                   rust-gix-discover-0.47.0
                                   rust-gix-error-0.1.0
                                   rust-gix-features-0.46.1
                                   rust-gix-filter-0.26.0
                                   rust-gix-fs-0.19.1
                                   rust-gix-glob-0.24.0
                                   rust-gix-hash-0.22.1
                                   rust-gix-hashtable-0.12.0
                                   rust-gix-ignore-0.19.0
                                   rust-gix-index-0.47.0
                                   rust-gix-lock-21.0.1
                                   rust-gix-object-0.56.0
                                   rust-gix-odb-0.76.0
                                   rust-gix-pack-0.66.0
                                   rust-gix-packetline-0.21.1
                                   rust-gix-path-0.11.1
                                   rust-gix-pathspec-0.15.1
                                   rust-gix-protocol-0.57.0
                                   rust-gix-quote-0.6.2
                                   rust-gix-ref-0.59.0
                                   rust-gix-refspec-0.37.0
                                   rust-gix-revision-0.41.0
                                   rust-gix-revwalk-0.27.0
                                   rust-gix-sec-0.13.1
                                   rust-gix-shallow-0.8.1
                                   rust-gix-status-0.26.0
                                   rust-gix-submodule-0.26.0
                                   rust-gix-tempfile-21.0.1
                                   rust-gix-trace-0.1.18
                                   rust-gix-transport-0.54.0
                                   rust-gix-traverse-0.53.0
                                   rust-gix-url-0.35.2
                                   rust-gix-utils-0.3.1
                                   rust-gix-validate-0.11.0
                                   rust-gix-worktree-0.48.0
                                   rust-glob-0.3.3
                                   rust-globset-0.4.18
                                   rust-grep-matcher-0.1.8
                                   rust-grep-regex-0.1.14
                                   rust-grep-searcher-0.1.16
                                   rust-hash32-0.3.1
                                   rust-hashbrown-0.12.3
                                   rust-hashbrown-0.14.5
                                   rust-hashbrown-0.15.5
                                   rust-hashbrown-0.16.1
                                   rust-heapless-0.8.0
                                   rust-heck-0.5.0
                                   rust-hermit-abi-0.5.2
                                   rust-home-0.5.11
                                   rust-httparse-1.10.1
                                   rust-iana-time-zone-0.1.65
                                   rust-iana-time-zone-haiku-0.1.2
                                   rust-icu-casemap-2.1.1
                                   rust-icu-casemap-data-2.1.1
                                   rust-icu-collections-2.1.1
                                   rust-icu-locale-core-2.1.1
                                   rust-icu-normalizer-2.1.1
                                   rust-icu-normalizer-data-2.1.1
                                   rust-icu-properties-2.1.2
                                   rust-icu-properties-data-2.1.2
                                   rust-icu-provider-2.1.1
                                   rust-id-arena-2.3.0
                                   rust-idna-1.1.0
                                   rust-idna-adapter-1.2.1
                                   rust-ignore-0.4.25
                                   rust-im-15.1.0
                                   rust-im-lists-0.12.1
                                   rust-im-rc-15.1.0
                                   rust-imara-diff-0.1.8
                                   rust-imara-diff-0.2.0
                                   rust-imbl-sized-chunks-0.1.3
                                   rust-indexmap-1.9.3
                                   rust-indexmap-2.13.0
                                   rust-indoc-2.0.7
                                   rust-is-docker-0.2.0
                                   rust-is-wsl-0.4.0
                                   rust-itoa-1.0.17
                                   rust-jiff-0.2.22
                                   rust-jiff-static-0.2.22
                                   rust-jiff-tzdb-0.1.5
                                   rust-jiff-tzdb-platform-0.1.3
                                   rust-js-sys-0.3.91
                                   rust-kstring-2.0.2
                                   rust-lasso-0.7.3
                                   rust-lazy-regex-3.6.0
                                   rust-lazy-regex-proc-macros-3.6.0
                                   rust-lazy-static-1.5.0
                                   rust-leb128fmt-0.1.0
                                   rust-libc-0.2.182
                                   rust-libloading-0.7.4
                                   rust-libloading-0.8.9
                                   rust-libm-0.2.16
                                   rust-libredox-0.1.14
                                   rust-linux-raw-sys-0.4.15
                                   rust-linux-raw-sys-0.12.1
                                   rust-litemap-0.8.1
                                   rust-litrs-1.0.0
                                   rust-lock-api-0.4.14
                                   rust-log-0.4.29
                                   rust-maybe-async-0.2.10
                                   rust-md-5-0.10.6
                                   rust-memchr-2.8.0
                                   rust-memmap2-0.9.10
                                   rust-minimad-0.13.1
                                   rust-mio-1.1.1
                                   rust-munge-0.4.7
                                   rust-munge-macro-0.4.7
                                   rust-nucleo-0.5.0
                                   rust-nucleo-matcher-0.3.1
                                   rust-num-bigint-0.4.6
                                   rust-num-integer-0.1.46
                                   rust-num-rational-0.4.2
                                   rust-num-traits-0.2.19
                                   rust-num-cpus-1.17.0
                                   rust-once-cell-1.21.3
                                   rust-open-5.3.3
                                   rust-ordered-float-5.1.0
                                   rust-parking-lot-0.12.5
                                   rust-parking-lot-core-0.9.12
                                   rust-paste-1.0.15
                                   rust-pathdiff-0.2.3
                                   rust-percent-encoding-2.3.2
                                   rust-pin-project-lite-0.2.17
                                   rust-plain-0.2.3
                                   rust-polling-3.11.0
                                   rust-portable-atomic-1.13.1
                                   rust-portable-atomic-util-0.2.5
                                   rust-potential-utf-0.1.4
                                   rust-ppv-lite86-0.2.21
                                   rust-pretty-0.12.5
                                   rust-prettyplease-0.2.37
                                   rust-proc-macro2-1.0.106
                                   rust-prodash-31.0.0
                                   rust-ptr-meta-0.3.1
                                   rust-ptr-meta-derive-0.3.1
                                   rust-pulldown-cmark-0.13.1
                                   rust-quickcheck-1.1.0
                                   rust-quote-1.0.44
                                   rust-r-efi-5.3.0
                                   rust-rancor-0.1.1
                                   rust-rand-0.8.5
                                   rust-rand-0.9.2
                                   rust-rand-0.10.0
                                   rust-rand-chacha-0.9.0
                                   rust-rand-core-0.6.4
                                   rust-rand-core-0.9.5
                                   rust-rand-core-0.10.0
                                   rust-rand-xoshiro-0.6.0
                                   rust-rand-xoshiro-0.7.0
                                   rust-rayon-1.11.0
                                   rust-rayon-core-1.13.0
                                   rust-redox-syscall-0.5.18
                                   rust-redox-syscall-0.7.3
                                   rust-ref-cast-1.0.25
                                   rust-ref-cast-impl-1.0.25
                                   rust-regex-1.12.3
                                   rust-regex-automata-0.4.14
                                   rust-regex-cursor-0.1.5
                                   rust-regex-syntax-0.8.10
                                   rust-rend-0.5.3
                                   rust-repr-offset-0.2.2
                                   rust-rkyv-0.8.15
                                   rust-rkyv-derive-0.8.15
                                   rust-ropey-1.6.1
                                   rust-rustc-hash-2.1.1
                                   rust-rustc-version-0.4.1
                                   rust-rustix-0.38.44
                                   rust-rustix-1.1.4
                                   rust-rustversion-1.0.22
                                   rust-ryu-1.0.23
                                   rust-safe-arch-0.7.4
                                   rust-same-file-1.0.6
                                   rust-scopeguard-1.2.0
                                   rust-semver-1.0.27
                                   rust-serde-1.0.228
                                   rust-serde-core-1.0.228
                                   rust-serde-derive-1.0.228
                                   rust-serde-json-1.0.149
                                   rust-serde-spanned-1.0.4
                                   rust-sha1-0.10.6
                                   rust-sha1-checked-0.10.0
                                   rust-shared-vector-0.4.5
                                   rust-shell-words-1.1.1
                                   rust-shlex-1.3.0
                                   rust-signal-hook-0.3.18
                                   rust-signal-hook-0.4.3
                                   rust-signal-hook-mio-0.2.5
                                   rust-signal-hook-registry-1.4.8
                                   rust-signal-hook-tokio-0.4.0
                                   rust-simdutf8-0.1.5
                                   rust-sized-chunks-0.6.5
                                   rust-slab-0.4.12
                                   rust-slotmap-1.1.1
                                   rust-smallvec-1.15.1
                                   rust-smartstring-1.0.1
                                   rust-smawk-0.3.2
                                   rust-socket2-0.6.2
                                   rust-sonic-number-0.1.1
                                   rust-sonic-rs-0.5.7
                                   rust-sonic-simd-0.1.3
                                   rust-stable-deref-trait-1.2.1
                                   rust-static-assertions-1.1.0
                                   rust-steel-core-0.8.2.0d51199
                                   rust-steel-derive-0.8.2.0d51199
                                   rust-steel-doc-0.8.2.0d51199
                                   rust-steel-gen-0.8.2.0d51199
                                   rust-steel-imbl-7.1.0
                                   rust-steel-parser-0.8.2.0d51199
                                   rust-steel-quickscope-0.3.2.0d51199
                                   rust-steel-rc-0.8.2.0d51199
                                   rust-str-indices-0.4.4
                                   rust-strict-0.2.0
                                   rust-strsim-0.11.1
                                   rust-syn-1.0.109
                                   rust-syn-2.0.117
                                   rust-synstructure-0.13.2
                                   rust-tempfile-3.26.0
                                   rust-termcolor-1.4.1
                                   rust-termimad-0.31.3
                                   rust-termina-0.1.1
                                   rust-termini-1.0.0
                                   rust-textwrap-0.16.2
                                   rust-thin-vec-0.2.14
                                   rust-thiserror-2.0.18
                                   rust-thiserror-impl-2.0.18
                                   rust-threadpool-1.8.1
                                   rust-tinystr-0.8.2
                                   rust-tinyvec-1.10.0
                                   rust-tinyvec-macros-0.1.1
                                   rust-tokio-1.49.0
                                   rust-tokio-macros-2.6.0
                                   rust-tokio-stream-0.1.18
                                   rust-toml-1.0.3+spec-1.1.0
                                   rust-toml-datetime-1.0.0+spec-1.1.0
                                   rust-toml-parser-1.0.9+spec-1.1.0
                                   rust-toml-writer-1.0.6+spec-1.1.0
                                   rust-tree-house-0.3.0
                                   rust-tree-house-bindings-0.2.3
                                   rust-tstr-0.2.4
                                   rust-tstr-proc-macros-0.2.2
                                   rust-typed-arena-2.0.2
                                   rust-typenum-1.19.0
                                   rust-typewit-1.14.2
                                   rust-uluru-3.1.0
                                   rust-unicase-2.9.0
                                   rust-unicode-bom-2.0.3
                                   rust-unicode-general-category-1.1.0
                                   rust-unicode-ident-1.0.24
                                   rust-unicode-linebreak-0.1.5
                                   rust-unicode-normalization-0.1.25
                                   rust-unicode-segmentation-1.12.0
                                   rust-unicode-width-0.1.12
                                   rust-unicode-width-0.2.2
                                   rust-unicode-xid-0.2.6
                                   rust-url-2.5.8
                                   rust-utf8-iter-1.0.4
                                   rust-uuid-1.21.0
                                   rust-version-check-0.9.5
                                   rust-walkdir-2.5.0
                                   rust-wasi-0.11.1+wasi-snapshot-preview1
                                   rust-wasip2-1.0.2+wasi-0.2.9
                                   rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                                   rust-wasm-bindgen-0.2.114
                                   rust-wasm-bindgen-macro-0.2.114
                                   rust-wasm-bindgen-macro-support-0.2.114
                                   rust-wasm-bindgen-shared-0.2.114
                                   rust-wasm-encoder-0.244.0
                                   rust-wasm-metadata-0.244.0
                                   rust-wasmparser-0.244.0
                                   rust-weak-table-0.3.2
                                   rust-which-8.0.0
                                   rust-wide-0.7.33
                                   rust-winapi-0.3.9
                                   rust-winapi-i686-pc-windows-gnu-0.4.0
                                   rust-winapi-util-0.1.11
                                   rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                   rust-windows-core-0.62.2
                                   rust-windows-implement-0.60.2
                                   rust-windows-interface-0.59.3
                                   rust-windows-link-0.2.1
                                   rust-windows-result-0.4.1
                                   rust-windows-strings-0.5.1
                                   rust-windows-sys-0.59.0
                                   rust-windows-sys-0.60.2
                                   rust-windows-sys-0.61.2
                                   rust-windows-targets-0.52.6
                                   rust-windows-targets-0.53.5
                                   rust-windows-aarch64-gnullvm-0.52.6
                                   rust-windows-aarch64-gnullvm-0.53.1
                                   rust-windows-aarch64-msvc-0.52.6
                                   rust-windows-aarch64-msvc-0.53.1
                                   rust-windows-i686-gnu-0.52.6
                                   rust-windows-i686-gnu-0.53.1
                                   rust-windows-i686-gnullvm-0.52.6
                                   rust-windows-i686-gnullvm-0.53.1
                                   rust-windows-i686-msvc-0.52.6
                                   rust-windows-i686-msvc-0.53.1
                                   rust-windows-x86-64-gnu-0.52.6
                                   rust-windows-x86-64-gnu-0.53.1
                                   rust-windows-x86-64-gnullvm-0.52.6
                                   rust-windows-x86-64-gnullvm-0.53.1
                                   rust-windows-x86-64-msvc-0.52.6
                                   rust-windows-x86-64-msvc-0.53.1
                                   rust-winnow-0.7.14
                                   rust-winsafe-0.0.19
                                   rust-wit-bindgen-0.51.0
                                   rust-wit-bindgen-core-0.51.0
                                   rust-wit-bindgen-rust-0.51.0
                                   rust-wit-bindgen-rust-macro-0.51.0
                                   rust-wit-component-0.244.0
                                   rust-wit-parser-0.244.0
                                   rust-writeable-0.6.2
                                   rust-xdg-3.0.0
                                   rust-yoke-0.8.1
                                   rust-yoke-derive-0.8.1
                                   rust-zerocopy-0.8.40
                                   rust-zerocopy-derive-0.8.40
                                   rust-zerofrom-0.1.6
                                   rust-zerofrom-derive-0.1.6
                                   rust-zerotrie-0.2.3
                                   rust-zerovec-0.11.5
                                   rust-zerovec-derive-0.11.2
                                   rust-zlib-rs-0.6.2
                                   rust-zmij-1.0.21))
                     (mise =>
                           (list rust-addr2line-0.25.1
                                 rust-adler2-2.0.1
                                 rust-aead-0.5.2
                                 rust-aes-0.8.4
                                 rust-aes-gcm-0.10.3
                                 rust-age-0.11.2
                                 rust-age-core-0.11.0
                                 rust-ahash-0.7.8
                                 rust-ahash-0.8.12
                                 rust-aho-corasick-1.1.4
                                 rust-allocator-api2-0.2.21
                                 rust-android-system-properties-0.1.5
                                 rust-ansi-str-0.9.0
                                 rust-ansitok-0.3.0
                                 rust-anstream-0.6.21
                                 rust-anstyle-1.0.13
                                 rust-anstyle-parse-0.2.7
                                 rust-anstyle-query-1.1.5
                                 rust-anstyle-wincon-3.0.11
                                 rust-anyhow-1.0.100
                                 rust-arbitrary-1.4.2
                                 rust-arc-swap-1.8.1
                                 rust-archspec-0.1.3
                                 rust-arrayref-0.3.9
                                 rust-arrayvec-0.7.6
                                 rust-asn1-rs-0.7.1
                                 rust-asn1-rs-derive-0.6.0
                                 rust-asn1-rs-impl-0.2.0
                                 rust-assert-json-diff-2.0.2
                                 rust-astral-tokio-tar-0.5.6
                                 rust-astral-async-zip-0.0.17
                                 rust-async-backtrace-0.2.7
                                 rust-async-backtrace-attributes-0.2.7
                                 rust-async-compression-0.4.37
                                 rust-async-fd-lock-0.2.0
                                 rust-async-once-cell-0.5.4
                                 rust-async-recursion-1.1.1
                                 rust-async-spooled-tempfile-0.1.0
                                 rust-async-trait-0.1.89
                                 rust-atomic-waker-1.1.2
                                 rust-autocfg-1.5.0
                                 rust-aws-config-1.8.12
                                 rust-aws-credential-types-1.2.11
                                 rust-aws-lc-fips-sys-0.13.11
                                 rust-aws-lc-rs-1.16.2
                                 rust-aws-lc-sys-0.39.0
                                 rust-aws-runtime-1.5.18
                                 rust-aws-sdk-s3-1.121.0
                                 rust-aws-sdk-sts-1.96.0
                                 rust-aws-sigv4-1.3.7
                                 rust-aws-smithy-async-1.2.11
                                 rust-aws-smithy-checksums-0.63.13
                                 rust-aws-smithy-eventstream-0.60.18
                                 rust-aws-smithy-http-0.62.6
                                 rust-aws-smithy-http-0.63.3
                                 rust-aws-smithy-http-client-1.1.9
                                 rust-aws-smithy-json-0.61.9
                                 rust-aws-smithy-observability-0.2.4
                                 rust-aws-smithy-query-0.60.13
                                 rust-aws-smithy-runtime-1.10.0
                                 rust-aws-smithy-runtime-api-1.11.3
                                 rust-aws-smithy-types-1.4.3
                                 rust-aws-smithy-xml-0.60.13
                                 rust-aws-types-1.3.11
                                 rust-backtrace-0.3.76
                                 rust-backtrace-ext-0.2.1
                                 rust-base16ct-0.2.0
                                 rust-base64-0.13.1
                                 rust-base64-0.21.7
                                 rust-base64-0.22.1
                                 rust-base64-simd-0.8.0
                                 rust-base64ct-1.8.3
                                 rust-basic-toml-0.1.10
                                 rust-bcrypt-pbkdf-0.10.0
                                 rust-bech32-0.9.1
                                 rust-beef-0.5.2
                                 rust-bindgen-0.72.1
                                 rust-binstall-tar-0.4.42
                                 rust-bit-set-0.6.0
                                 rust-bit-set-0.8.0
                                 rust-bit-vec-0.7.0
                                 rust-bit-vec-0.8.0
                                 rust-bitflags-2.10.0
                                 rust-bitvec-1.0.1
                                 rust-blake2-0.10.6
                                 rust-blake3-1.8.3
                                 rust-block-buffer-0.10.4
                                 rust-block-padding-0.3.3
                                 rust-blowfish-0.9.1
                                 rust-bstr-1.12.1
                                 rust-built-0.8.0
                                 rust-bumpalo-3.19.1
                                 rust-bytecount-0.6.9
                                 rust-byteorder-1.5.0
                                 rust-bytes-1.11.1
                                 rust-bytes-utils-0.1.4
                                 rust-bytesize-2.3.1
                                 rust-bzip2-0.5.2
                                 rust-bzip2-0.6.1
                                 rust-bzip2-sys-0.1.13+1.0.8
                                 rust-cache-control-0.2.0
                                 rust-calm-io-0.1.1
                                 rust-calmio-filters-0.1.0
                                 rust-cbc-0.1.2
                                 rust-cc-1.2.55
                                 rust-cesu8-1.1.0
                                 rust-cexpr-0.6.0
                                 rust-cfg-if-1.0.4
                                 rust-cfg-aliases-0.2.1
                                 rust-chacha20-0.9.1
                                 rust-chacha20poly1305-0.10.1
                                 rust-chrono-0.4.43
                                 rust-chrono-tz-0.9.0
                                 rust-chrono-tz-build-0.3.0
                                 rust-ci-info-0.14.15
                                 rust-cipher-0.4.4
                                 rust-clang-sys-1.8.1
                                 rust-clap-4.5.56
                                 rust-clap-sort-1.0.3
                                 rust-clap-builder-4.5.56
                                 rust-clap-derive-4.5.55
                                 rust-clap-lex-0.7.7
                                 rust-clru-0.6.2
                                 rust-clx-1.3.0
                                 rust-cmake-0.1.57
                                 rust-coalesced-map-0.1.2
                                 rust-color-eyre-0.6.5
                                 rust-color-print-0.3.7
                                 rust-color-print-proc-macro-0.3.7
                                 rust-color-spantrace-0.3.0
                                 rust-colorchoice-1.0.4
                                 rust-colored-3.1.1
                                 rust-combine-4.6.7
                                 rust-comfy-table-7.2.2
                                 rust-compression-codecs-0.4.36
                                 rust-compression-core-0.4.31
                                 rust-concurrent-queue-2.5.0
                                 rust-configparser-3.1.0
                                 rust-confique-0.3.1
                                 rust-confique-macro-0.0.12
                                 rust-console-0.15.11
                                 rust-console-0.16.2
                                 rust-const-oid-0.9.6
                                 rust-const-format-0.2.35
                                 rust-const-format-proc-macros-0.2.34
                                 rust-constant-time-eq-0.3.1
                                 rust-constant-time-eq-0.4.2
                                 rust-contracts-0.6.7
                                 rust-convert-case-0.10.0
                                 rust-cookie-factory-0.3.3
                                 rust-core-foundation-0.9.4
                                 rust-core-foundation-0.10.1
                                 rust-core-foundation-sys-0.8.7
                                 rust-countme-3.0.1
                                 rust-cpufeatures-0.2.17
                                 rust-crc-3.3.0
                                 rust-crc-catalog-2.4.0
                                 rust-crc-fast-1.9.0
                                 rust-crc32fast-1.5.0
                                 rust-crossbeam-channel-0.5.15
                                 rust-crossbeam-deque-0.8.6
                                 rust-crossbeam-epoch-0.9.18
                                 rust-crossbeam-utils-0.8.21
                                 rust-crossterm-0.29.0
                                 rust-crossterm-winapi-0.9.1
                                 rust-crypto-bigint-0.5.5
                                 rust-crypto-common-0.1.7
                                 rust-crypto-secretbox-0.1.1
                                 rust-ctor-0.4.3
                                 rust-ctor-proc-macro-0.0.6
                                 rust-ctr-0.9.2
                                 rust-curve25519-dalek-4.1.3
                                 rust-curve25519-dalek-derive-0.1.1
                                 rust-darling-0.20.11
                                 rust-darling-0.21.3
                                 rust-darling-core-0.20.11
                                 rust-darling-core-0.21.3
                                 rust-darling-macro-0.20.11
                                 rust-darling-macro-0.21.3
                                 rust-dashmap-5.5.3
                                 rust-dashmap-6.1.0
                                 rust-data-encoding-2.10.0
                                 rust-deadpool-0.12.3
                                 rust-deadpool-runtime-0.1.4
                                 rust-decoded-char-0.1.1
                                 rust-deflate64-0.1.10
                                 rust-demand-1.8.2
                                 rust-der-0.7.10
                                 rust-der-parser-10.0.0
                                 rust-der-derive-0.7.3
                                 rust-deranged-0.5.5
                                 rust-derive-arbitrary-1.4.2
                                 rust-derive-builder-0.20.2
                                 rust-derive-builder-core-0.20.2
                                 rust-derive-builder-macro-0.20.2
                                 rust-derive-more-2.1.1
                                 rust-derive-more-impl-2.1.1
                                 rust-deunicode-1.6.2
                                 rust-diff-0.1.13
                                 rust-digest-0.10.7
                                 rust-directories-6.0.0
                                 rust-dirs-6.0.0
                                 rust-dirs-sys-0.5.0
                                 rust-displaydoc-0.2.5
                                 rust-document-features-0.2.12
                                 rust-dotenvy-0.15.7
                                 rust-dtor-0.0.6
                                 rust-dtor-proc-macro-0.0.5
                                 rust-duct-0.13.7
                                 rust-duct-1.1.1
                                 rust-dunce-1.0.5
                                 rust-dyn-clone-1.0.20
                                 rust-ecdsa-0.16.9
                                 rust-ed25519-2.2.3
                                 rust-ed25519-dalek-2.2.0
                                 rust-either-1.15.0
                                 rust-elliptic-curve-0.13.8
                                 rust-elsa-1.11.2
                                 rust-encode-unicode-1.0.0
                                 rust-encoding-rs-0.8.35
                                 rust-enum-as-inner-0.6.1
                                 rust-enum-dispatch-0.3.13
                                 rust-env-filter-0.1.4
                                 rust-env-home-0.1.0
                                 rust-env-logger-0.11.8
                                 rust-envmnt-0.10.4
                                 rust-equivalent-1.0.2
                                 rust-erased-serde-0.4.9
                                 rust-errno-0.2.8
                                 rust-errno-0.3.14
                                 rust-errno-dragonfly-0.1.2
                                 rust-event-listener-5.4.1
                                 rust-exec-0.3.1
                                 rust-expr-lang-1.1.0
                                 rust-eyre-0.6.12
                                 rust-fancy-regex-0.16.2
                                 rust-faster-hex-0.10.0
                                 rust-fastrand-2.3.0
                                 rust-ff-0.13.1
                                 rust-fiat-crypto-0.2.9
                                 rust-file-url-0.2.7
                                 rust-filetime-0.2.27
                                 rust-filetime-creation-0.2.0
                                 rust-find-crate-0.6.3
                                 rust-find-msvc-tools-0.1.9
                                 rust-fixedbitset-0.5.7
                                 rust-flagset-0.4.7
                                 rust-flate2-1.1.8
                                 rust-float-cmp-0.10.0
                                 rust-fluent-0.16.1
                                 rust-fluent-bundle-0.15.3
                                 rust-fluent-langneg-0.13.1
                                 rust-fluent-syntax-0.11.1
                                 rust-fnv-1.0.7
                                 rust-foldhash-0.1.5
                                 rust-foldhash-0.2.0
                                 rust-foreign-types-0.3.2
                                 rust-foreign-types-shared-0.1.1
                                 rust-form-urlencoded-1.2.2
                                 rust-fs-err-3.3.0
                                 rust-fs4-0.13.1
                                 rust-fs-extra-1.3.0
                                 rust-fsio-0.4.1
                                 rust-fslock-0.2.1
                                 rust-funty-2.0.0
                                 rust-futures-0.3.31
                                 rust-futures-channel-0.3.31
                                 rust-futures-core-0.3.31
                                 rust-futures-executor-0.3.31
                                 rust-futures-io-0.3.31
                                 rust-futures-lite-2.6.1
                                 rust-futures-macro-0.3.31
                                 rust-futures-sink-0.3.31
                                 rust-futures-task-0.3.31
                                 rust-futures-util-0.3.31
                                 rust-fuzzy-matcher-0.3.7
                                 rust-generator-0.7.5
                                 rust-generic-array-0.14.7
                                 rust-getrandom-0.2.17
                                 rust-getrandom-0.3.4
                                 rust-getset-0.1.6
                                 rust-ghash-0.5.1
                                 rust-gimli-0.32.3
                                 rust-gix-0.78.0
                                 rust-gix-actor-0.38.0
                                 rust-gix-archive-0.27.0
                                 rust-gix-attributes-0.30.0
                                 rust-gix-bitmap-0.2.15
                                 rust-gix-blame-0.8.0
                                 rust-gix-chunk-0.5.0
                                 rust-gix-command-0.7.0
                                 rust-gix-commitgraph-0.32.0
                                 rust-gix-config-0.51.0
                                 rust-gix-config-value-0.17.0
                                 rust-gix-credentials-0.35.0
                                 rust-gix-date-0.13.0
                                 rust-gix-diff-0.58.0
                                 rust-gix-dir-0.20.0
                                 rust-gix-discover-0.46.0
                                 rust-gix-error-0.0.0
                                 rust-gix-features-0.46.0
                                 rust-gix-filter-0.25.0
                                 rust-gix-fs-0.19.0
                                 rust-gix-glob-0.24.0
                                 rust-gix-hash-0.22.0
                                 rust-gix-hashtable-0.12.0
                                 rust-gix-ignore-0.19.0
                                 rust-gix-index-0.46.0
                                 rust-gix-lock-21.0.0
                                 rust-gix-mailmap-0.30.0
                                 rust-gix-negotiate-0.26.0
                                 rust-gix-object-0.55.0
                                 rust-gix-odb-0.75.0
                                 rust-gix-pack-0.65.0
                                 rust-gix-packetline-0.21.0
                                 rust-gix-path-0.11.0
                                 rust-gix-pathspec-0.15.0
                                 rust-gix-prompt-0.13.0
                                 rust-gix-protocol-0.56.0
                                 rust-gix-quote-0.6.1
                                 rust-gix-ref-0.58.0
                                 rust-gix-refspec-0.36.0
                                 rust-gix-revision-0.40.0
                                 rust-gix-revwalk-0.26.0
                                 rust-gix-sec-0.13.0
                                 rust-gix-shallow-0.8.0
                                 rust-gix-status-0.25.0
                                 rust-gix-submodule-0.25.0
                                 rust-gix-tempfile-21.0.0
                                 rust-gix-trace-0.1.17
                                 rust-gix-transport-0.53.0
                                 rust-gix-traverse-0.52.0
                                 rust-gix-url-0.35.0
                                 rust-gix-utils-0.3.1
                                 rust-gix-validate-0.11.0
                                 rust-gix-worktree-0.47.0
                                 rust-gix-worktree-state-0.25.0
                                 rust-gix-worktree-stream-0.27.0
                                 rust-glob-0.3.3
                                 rust-globset-0.4.18
                                 rust-globwalk-0.9.1
                                 rust-group-0.13.0
                                 rust-h2-0.3.27
                                 rust-h2-0.4.13
                                 rust-halfbrown-0.4.0
                                 rust-hash32-0.3.1
                                 rust-hashbrown-0.12.3
                                 rust-hashbrown-0.14.5
                                 rust-hashbrown-0.15.5
                                 rust-hashbrown-0.16.1
                                 rust-heapless-0.8.0
                                 rust-heck-0.5.0
                                 rust-hermit-abi-0.5.2
                                 rust-hex-0.4.3
                                 rust-hkdf-0.12.4
                                 rust-hmac-0.12.1
                                 rust-homedir-0.3.6
                                 rust-http-0.2.12
                                 rust-http-1.4.0
                                 rust-http-auth-0.1.10
                                 rust-http-body-0.4.6
                                 rust-http-body-1.0.1
                                 rust-http-body-util-0.1.3
                                 rust-http-cache-semantics-2.1.1
                                 rust-http-serde-2.1.1
                                 rust-httparse-1.10.1
                                 rust-httpdate-1.0.3
                                 rust-human-format-1.2.1
                                 rust-humansize-2.1.3
                                 rust-humantime-2.3.0
                                 rust-hyper-0.14.32
                                 rust-hyper-1.8.1
                                 rust-hyper-rustls-0.24.2
                                 rust-hyper-rustls-0.27.7
                                 rust-hyper-tls-0.6.0
                                 rust-hyper-util-0.1.20
                                 rust-i18n-config-0.4.8
                                 rust-i18n-embed-0.15.4
                                 rust-i18n-embed-fl-0.9.4
                                 rust-i18n-embed-impl-0.8.4
                                 rust-iana-time-zone-0.1.65
                                 rust-iana-time-zone-haiku-0.1.2
                                 rust-icu-collections-2.1.1
                                 rust-icu-locale-core-2.1.1
                                 rust-icu-normalizer-2.1.1
                                 rust-icu-normalizer-data-2.1.1
                                 rust-icu-properties-2.1.2
                                 rust-icu-properties-data-2.1.2
                                 rust-icu-provider-2.1.1
                                 rust-ident-case-1.0.1
                                 rust-idna-1.1.0
                                 rust-idna-adapter-1.2.1
                                 rust-ignore-0.4.25
                                 rust-imara-diff-0.1.8
                                 rust-impl-tools-0.11.4
                                 rust-impl-tools-lib-0.11.4
                                 rust-indenter-0.3.4
                                 rust-indexmap-1.9.3
                                 rust-indexmap-2.13.0
                                 rust-indicatif-0.17.11
                                 rust-indoc-2.0.7
                                 rust-inout-0.1.4
                                 rust-insta-1.46.3
                                 rust-intl-memoizer-0.5.3
                                 rust-intl-pluralrules-7.0.2
                                 rust-io-close-0.3.7
                                 rust-io-tee-0.1.1
                                 rust-ipnet-2.11.0
                                 rust-iri-string-0.7.10
                                 rust-is-ci-1.2.0
                                 rust-is-terminal-polyfill-1.70.2
                                 rust-itertools-0.10.5
                                 rust-itertools-0.12.1
                                 rust-itertools-0.13.0
                                 rust-itertools-0.14.0
                                 rust-itoa-1.0.17
                                 rust-jiff-0.2.18
                                 rust-jiff-static-0.2.18
                                 rust-jiff-tzdb-0.1.5
                                 rust-jiff-tzdb-platform-0.1.3
                                 rust-jni-0.21.1
                                 rust-jni-sys-0.3.0
                                 rust-jobserver-0.1.34
                                 rust-js-sys-0.3.85
                                 rust-json-number-0.4.10
                                 rust-json-patch-4.1.0
                                 rust-json-syntax-0.12.5
                                 rust-jsonptr-0.7.1
                                 rust-junction-1.4.1
                                 rust-jwt-0.16.0
                                 rust-kdl-6.5.0
                                 rust-known-folders-1.4.1
                                 rust-kstring-2.0.2
                                 rust-lazy-regex-3.5.1
                                 rust-lazy-regex-proc-macros-3.5.1
                                 rust-lazy-static-1.5.0
                                 rust-lexical-7.0.5
                                 rust-lexical-core-1.0.6
                                 rust-lexical-parse-float-1.0.6
                                 rust-lexical-parse-integer-1.0.6
                                 rust-lexical-util-1.0.7
                                 rust-lexical-write-float-1.0.6
                                 rust-lexical-write-integer-1.0.6
                                 rust-libbz2-rs-sys-0.2.2
                                 rust-libc-0.2.180
                                 rust-libloading-0.8.9
                                 rust-libloading-0.9.0
                                 rust-libm-0.2.16
                                 rust-libredox-0.1.12
                                 rust-linux-raw-sys-0.4.15
                                 rust-linux-raw-sys-0.11.0
                                 rust-litemap-0.8.1
                                 rust-litrs-1.0.0
                                 rust-lock-api-0.4.14
                                 rust-locspan-0.8.2
                                 rust-locspan-derive-0.6.0
                                 rust-log-0.4.29
                                 rust-logos-0.12.1
                                 rust-logos-derive-0.12.1
                                 rust-loom-0.5.6
                                 rust-lru-0.16.3
                                 rust-lru-slab-0.1.2
                                 rust-lua-src-550.0.0
                                 rust-luajit-src-210.6.6+707c12b
                                 rust-lzma-rs-0.3.0
                                 rust-lzma-rust-0.1.7
                                 rust-lzma-rust2-0.15.7
                                 rust-lzma-sys-0.1.20
                                 rust-matchers-0.2.0
                                 rust-maybe-async-0.2.10
                                 rust-md-5-0.10.6
                                 rust-memchr-2.7.6
                                 rust-memmap2-0.9.9
                                 rust-memoffset-0.9.1
                                 rust-miette-7.6.0
                                 rust-miette-derive-7.6.0
                                 rust-mime-0.3.17
                                 rust-mime-guess-2.0.5
                                 rust-minimal-lexical-0.2.1
                                 rust-minisign-verify-0.2.4
                                 rust-miniz-oxide-0.8.9
                                 rust-mio-1.1.1
                                 rust-mlua-0.11.6
                                 rust-mlua-sys-0.10.0
                                 rust-mlua-derive-0.11.0
                                 rust-mockito-1.7.2
                                 rust-multimap-0.10.1
                                 rust-native-tls-0.2.14
                                 rust-ndk-context-0.1.1
                                 rust-netrc-rs-0.1.2
                                 rust-nix-0.30.1
                                 rust-nix-0.31.1
                                 rust-nom-7.1.3
                                 rust-nom-8.0.0
                                 rust-nom-language-0.1.0
                                 rust-nt-time-0.8.1
                                 rust-nu-ansi-term-0.50.3
                                 rust-num-0.4.3
                                 rust-num-bigint-0.4.6
                                 rust-num-bigint-dig-0.8.6
                                 rust-num-complex-0.4.6
                                 rust-num-conv-0.2.0
                                 rust-num-integer-0.1.46
                                 rust-num-iter-0.1.45
                                 rust-num-rational-0.4.2
                                 rust-num-traits-0.2.19
                                 rust-num-cpus-1.17.0
                                 rust-number-prefix-0.4.0
                                 rust-oauth2-5.0.0
                                 rust-objc2-0.6.3
                                 rust-objc2-encode-4.1.0
                                 rust-objc2-foundation-0.3.2
                                 rust-object-0.37.3
                                 rust-oci-client-0.15.0
                                 rust-oci-spec-0.8.4
                                 rust-oid-registry-0.8.1
                                 rust-olpc-cjson-0.1.4
                                 rust-once-cell-1.21.3
                                 rust-once-cell-polyfill-1.70.2
                                 rust-opaque-debug-0.3.1
                                 rust-openidconnect-4.0.1
                                 rust-openssl-0.10.75
                                 rust-openssl-macros-0.1.1
                                 rust-openssl-probe-0.1.6
                                 rust-openssl-probe-0.2.1
                                 rust-openssl-sys-0.9.111
                                 rust-option-ext-0.2.0
                                 rust-ordered-float-2.10.1
                                 rust-os-release-0.1.0
                                 rust-os-pipe-1.2.3
                                 rust-outref-0.5.2
                                 rust-owo-colors-4.2.3
                                 rust-p256-0.13.2
                                 rust-p384-0.13.1
                                 rust-papergrid-0.17.0
                                 rust-parking-2.2.1
                                 rust-parking-lot-0.12.5
                                 rust-parking-lot-core-0.9.12
                                 rust-parse-zoneinfo-0.3.1
                                 rust-password-hash-0.5.0
                                 rust-paste-1.0.15
                                 rust-path-absolutize-3.1.1
                                 rust-path-dedot-3.1.1
                                 rust-path-resolver-0.2.5
                                 rust-pbkdf2-0.12.2
                                 rust-pem-3.0.6
                                 rust-pem-rfc7468-0.7.0
                                 rust-percent-encoding-2.3.2
                                 rust-pest-2.8.5
                                 rust-pest-derive-2.8.5
                                 rust-pest-generator-2.8.5
                                 rust-pest-meta-2.8.5
                                 rust-petgraph-0.8.3
                                 rust-phf-0.11.3
                                 rust-phf-codegen-0.11.3
                                 rust-phf-generator-0.11.3
                                 rust-phf-shared-0.11.3
                                 rust-pin-project-1.1.10
                                 rust-pin-project-internal-1.1.10
                                 rust-pin-project-lite-0.2.16
                                 rust-pin-utils-0.1.0
                                 rust-pkcs1-0.7.5
                                 rust-pkcs5-0.7.1
                                 rust-pkcs8-0.10.2
                                 rust-pkg-config-0.3.32
                                 rust-platforms-3.7.0
                                 rust-plist-1.8.0
                                 rust-poly1305-0.8.0
                                 rust-polyval-0.6.2
                                 rust-portable-atomic-1.13.1
                                 rust-portable-atomic-util-0.2.5
                                 rust-potential-utf-0.1.4
                                 rust-powerfmt-0.2.0
                                 rust-ppmd-rust-1.4.0
                                 rust-ppv-lite86-0.2.21
                                 rust-pretty-assertions-1.4.1
                                 rust-prettyplease-0.2.37
                                 rust-primeorder-0.13.6
                                 rust-proc-macro-error-1.0.4
                                 rust-proc-macro-error-attr-1.0.4
                                 rust-proc-macro-error-attr2-2.0.0
                                 rust-proc-macro-error2-2.0.1
                                 rust-proc-macro2-1.0.106
                                 rust-prodash-31.0.0
                                 rust-proptest-1.10.0
                                 rust-prost-0.14.3
                                 rust-prost-build-0.14.3
                                 rust-prost-derive-0.14.3
                                 rust-prost-reflect-0.16.3
                                 rust-prost-reflect-build-0.16.0
                                 rust-prost-reflect-derive-0.16.0
                                 rust-prost-types-0.14.3
                                 rust-purl-0.1.6
                                 rust-quick-error-1.2.3
                                 rust-quick-xml-0.37.5
                                 rust-quick-xml-0.38.4
                                 rust-quinn-0.11.9
                                 rust-quinn-proto-0.11.13
                                 rust-quinn-udp-0.5.14
                                 rust-quote-1.0.44
                                 rust-r-efi-5.3.0
                                 rust-radium-0.7.0
                                 rust-rand-0.8.5
                                 rust-rand-0.9.2
                                 rust-rand-chacha-0.3.1
                                 rust-rand-chacha-0.9.0
                                 rust-rand-core-0.6.4
                                 rust-rand-core-0.9.5
                                 rust-rand-xorshift-0.4.0
                                 rust-rattler-0.39.14
                                 rust-rattler-cache-0.6.13
                                 rust-rattler-conda-types-0.43.4
                                 rust-rattler-digest-1.2.2
                                 rust-rattler-macros-1.0.12
                                 rust-rattler-menuinst-0.2.48
                                 rust-rattler-networking-0.26.1
                                 rust-rattler-package-streaming-0.24.1
                                 rust-rattler-pty-0.2.9
                                 rust-rattler-redaction-0.1.13
                                 rust-rattler-repodata-gateway-0.26.1
                                 rust-rattler-shell-0.26.1
                                 rust-rattler-solve-4.2.5
                                 rust-rattler-virtual-packages-2.3.10
                                 rust-rayon-1.11.0
                                 rust-rayon-core-1.13.0
                                 rust-redox-syscall-0.5.18
                                 rust-redox-syscall-0.7.0
                                 rust-redox-users-0.5.2
                                 rust-ref-cast-1.0.25
                                 rust-ref-cast-impl-1.0.25
                                 rust-reflink-copy-0.1.28
                                 rust-regex-1.12.2
                                 rust-regex-automata-0.4.13
                                 rust-regex-lite-0.1.8
                                 rust-regex-syntax-0.6.29
                                 rust-regex-syntax-0.8.8
                                 rust-reqwest-0.12.28
                                 rust-reqwest-0.13.1
                                 rust-reqwest-middleware-0.4.2
                                 rust-resolvo-0.10.2
                                 rust-retry-policies-0.5.1
                                 rust-rfc6979-0.4.0
                                 rust-ring-0.17.14
                                 rust-rmcp-0.3.2
                                 rust-rmcp-macros-0.3.2
                                 rust-rmp-0.8.15
                                 rust-rmp-serde-1.3.1
                                 rust-roff-0.2.2
                                 rust-rops-0.1.6
                                 rust-rowan-0.15.17
                                 rust-rsa-0.9.10
                                 rust-rust-embed-8.11.0
                                 rust-rust-embed-impl-8.11.0
                                 rust-rust-embed-utils-8.11.0
                                 rust-rustc-demangle-0.1.27
                                 rust-rustc-hash-1.1.0
                                 rust-rustc-hash-2.1.1
                                 rust-rustc-version-0.4.1
                                 rust-rusticata-macros-4.1.0
                                 rust-rustix-0.38.44
                                 rust-rustix-1.1.3
                                 rust-rustls-0.21.12
                                 rust-rustls-0.23.36
                                 rust-rustls-native-certs-0.8.3
                                 rust-rustls-pki-types-1.14.0
                                 rust-rustls-platform-verifier-0.6.2
                                 rust-rustls-platform-verifier-android-0.1.1
                                 rust-rustls-webpki-0.101.7
                                 rust-rustls-webpki-0.103.10
                                 rust-rustversion-1.0.22
                                 rust-rusty-fork-0.3.1
                                 rust-ryu-1.0.22
                                 rust-ryu-js-0.2.2
                                 rust-salsa20-0.10.2
                                 rust-same-file-1.0.6
                                 rust-scc-2.4.0
                                 rust-schannel-0.1.28
                                 rust-schemars-0.9.0
                                 rust-schemars-1.2.1
                                 rust-schemars-derive-1.2.1
                                 rust-scoped-tls-1.0.1
                                 rust-scopeguard-1.2.0
                                 rust-scrypt-0.11.0
                                 rust-sct-0.7.1
                                 rust-sdd-3.0.10
                                 rust-sec1-0.7.3
                                 rust-secrecy-0.10.3
                                 rust-security-framework-2.11.1
                                 rust-security-framework-3.5.1
                                 rust-security-framework-sys-2.15.0
                                 rust-self-replace-1.5.0
                                 rust-self-cell-0.10.3
                                 rust-self-cell-1.2.2
                                 rust-self-update-0.42.0
                                 rust-semver-1.0.27
                                 rust-serde-1.0.228
                                 rust-serde-untagged-0.1.9
                                 rust-serde-value-0.7.0
                                 rust-serde-bytes-0.11.19
                                 rust-serde-core-1.0.228
                                 rust-serde-derive-1.0.228
                                 rust-serde-derive-internals-0.29.1
                                 rust-serde-ignored-0.1.14
                                 rust-serde-json-1.0.149
                                 rust-serde-path-to-error-0.1.20
                                 rust-serde-plain-1.0.2
                                 rust-serde-regex-1.1.0
                                 rust-serde-repr-0.1.20
                                 rust-serde-spanned-1.0.4
                                 rust-serde-urlencoded-0.7.1
                                 rust-serde-with-3.16.1
                                 rust-serde-with-macros-3.16.1
                                 rust-serde-yaml-0.9.34+deprecated
                                 rust-serial-test-3.3.1
                                 rust-serial-test-derive-3.3.1
                                 rust-sevenz-rust-0.6.1
                                 rust-sevenz-rust2-0.19.4
                                 rust-sha1-0.10.6
                                 rust-sha1-checked-0.10.0
                                 rust-sha2-0.10.9
                                 rust-sharded-slab-0.1.7
                                 rust-shared-child-1.1.1
                                 rust-shared-thread-0.2.0
                                 rust-shell-escape-0.1.5
                                 rust-shell-words-1.1.1
                                 rust-shellexpand-3.1.1
                                 rust-shlex-1.3.0
                                 rust-sigchld-0.2.4
                                 rust-signal-hook-0.3.18
                                 rust-signal-hook-0.4.3
                                 rust-signal-hook-registry-1.4.8
                                 rust-signature-2.2.0
                                 rust-sigstore-0.13.0
                                 rust-sigstore-protobuf-specs-derive-0.0.1
                                 rust-sigstore-verification-0.2.1
                                 rust-sigstore-protobuf-specs-0.5.0
                                 rust-simd-adler32-0.3.8
                                 rust-simd-json-0.17.0
                                 rust-simdutf8-0.1.5
                                 rust-similar-2.7.0
                                 rust-simple-spawn-blocking-1.1.0
                                 rust-siphasher-1.0.2
                                 rust-slab-0.4.12
                                 rust-slug-0.1.6
                                 rust-smallstr-0.3.1
                                 rust-smallvec-1.15.1
                                 rust-snafu-0.8.9
                                 rust-snafu-derive-0.8.9
                                 rust-snap-1.1.1
                                 rust-socket2-0.5.10
                                 rust-socket2-0.6.2
                                 rust-spin-0.9.8
                                 rust-spin-0.10.0
                                 rust-spki-0.7.3
                                 rust-stable-deref-trait-1.2.1
                                 rust-static-assertions-1.1.0
                                 rust-strsim-0.11.1
                                 rust-strum-0.27.2
                                 rust-strum-macros-0.27.2
                                 rust-subtle-2.6.1
                                 rust-superslice-1.0.0
                                 rust-supports-color-3.0.2
                                 rust-supports-hyperlinks-3.2.0
                                 rust-supports-unicode-3.0.0
                                 rust-syn-1.0.109
                                 rust-syn-2.0.114
                                 rust-sync-wrapper-1.0.2
                                 rust-synstructure-0.13.2
                                 rust-sys-info-0.9.1
                                 rust-sysctl-0.5.5
                                 rust-system-configuration-0.7.0
                                 rust-system-configuration-sys-0.6.0
                                 rust-tabled-0.20.0
                                 rust-tabled-derive-0.11.0
                                 rust-tap-1.0.1
                                 rust-taplo-0.14.0
                                 rust-tar-0.4.45
                                 rust-tempfile-3.24.0
                                 rust-tera-1.20.1
                                 rust-termcolor-1.4.1
                                 rust-terminal-size-0.4.3
                                 rust-test-log-0.2.19
                                 rust-test-log-macros-0.2.19
                                 rust-testing-table-0.3.0
                                 rust-text-size-1.1.1
                                 rust-textwrap-0.16.2
                                 rust-thiserror-1.0.69
                                 rust-thiserror-2.0.18
                                 rust-thiserror-impl-1.0.69
                                 rust-thiserror-impl-2.0.18
                                 rust-thread-local-1.1.9
                                 rust-time-0.3.47
                                 rust-time-core-0.1.8
                                 rust-time-macros-0.2.27
                                 rust-tinystr-0.8.2
                                 rust-tinyvec-1.10.0
                                 rust-tinyvec-macros-0.1.1
                                 rust-tls-codec-0.4.2
                                 rust-tls-codec-derive-0.4.2
                                 rust-tokio-1.49.0
                                 rust-tokio-macros-2.6.0
                                 rust-tokio-native-tls-0.3.1
                                 rust-tokio-retry-0.3.0
                                 rust-tokio-rustls-0.24.1
                                 rust-tokio-rustls-0.26.4
                                 rust-tokio-stream-0.1.18
                                 rust-tokio-util-0.7.18
                                 rust-toml-0.5.11
                                 rust-toml-0.9.11+spec-1.1.0
                                 rust-toml-datetime-0.7.5+spec-1.1.0
                                 rust-toml-edit-0.24.0+spec-1.1.0
                                 rust-toml-parser-1.0.6+spec-1.1.0
                                 rust-toml-writer-1.0.6+spec-1.1.0
                                 rust-tough-0.21.0
                                 rust-tower-0.5.3
                                 rust-tower-http-0.6.8
                                 rust-tower-layer-0.3.3
                                 rust-tower-service-0.3.3
                                 rust-tracing-0.1.44
                                 rust-tracing-attributes-0.1.31
                                 rust-tracing-core-0.1.36
                                 rust-tracing-error-0.2.1
                                 rust-tracing-log-0.2.0
                                 rust-tracing-subscriber-0.3.22
                                 rust-try-lock-0.2.5
                                 rust-type-map-0.5.1
                                 rust-typed-path-0.9.3
                                 rust-typed-path-0.12.2
                                 rust-typeid-1.0.3
                                 rust-typenum-1.19.0
                                 rust-ubi-0.8.4
                                 rust-ucd-trie-0.1.7
                                 rust-uluru-3.1.0
                                 rust-unarray-0.1.4
                                 rust-unic-langid-0.9.6
                                 rust-unic-langid-impl-0.9.6
                                 rust-unicase-2.9.0
                                 rust-unicode-bom-2.0.3
                                 rust-unicode-ident-1.0.22
                                 rust-unicode-linebreak-0.1.5
                                 rust-unicode-normalization-0.1.25
                                 rust-unicode-segmentation-1.12.0
                                 rust-unicode-width-0.1.14
                                 rust-unicode-width-0.2.2
                                 rust-unicode-xid-0.2.6
                                 rust-universal-hash-0.5.1
                                 rust-unsafe-libyaml-0.2.11
                                 rust-untrusted-0.7.1
                                 rust-untrusted-0.9.0
                                 rust-url-2.5.8
                                 rust-urlencoding-2.1.3
                                 rust-usage-lib-2.16.1
                                 rust-utf8-decode-1.0.1
                                 rust-utf8-iter-1.0.4
                                 rust-utf8parse-0.2.2
                                 rust-uuid-1.20.0
                                 rust-valuable-0.1.1
                                 rust-value-trait-0.12.1
                                 rust-vcpkg-0.2.15
                                 rust-version-check-0.9.5
                                 rust-versions-6.3.2
                                 rust-versions-7.0.0
                                 rust-vsimd-0.8.0
                                 rust-vte-0.14.1
                                 rust-wait-timeout-0.2.1
                                 rust-walkdir-2.5.0
                                 rust-want-0.3.1
                                 rust-wasi-0.11.1+wasi-snapshot-preview1
                                 rust-wasip2-1.0.2+wasi-0.2.9
                                 rust-wasm-bindgen-0.2.108
                                 rust-wasm-bindgen-futures-0.4.58
                                 rust-wasm-bindgen-macro-0.2.108
                                 rust-wasm-bindgen-macro-support-0.2.108
                                 rust-wasm-bindgen-shared-0.2.108
                                 rust-wasm-streams-0.4.2
                                 rust-wasmtimer-0.4.3
                                 rust-web-sys-0.3.85
                                 rust-web-time-1.1.0
                                 rust-webbrowser-1.0.6
                                 rust-webpki-root-certs-1.0.5
                                 rust-webpki-roots-1.0.5
                                 rust-which-7.0.3
                                 rust-which-8.0.0
                                 rust-widestring-1.2.1
                                 rust-winapi-0.3.9
                                 rust-winapi-i686-pc-windows-gnu-0.4.0
                                 rust-winapi-util-0.1.11
                                 rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                 rust-windows-0.48.0
                                 rust-windows-0.61.3
                                 rust-windows-collections-0.2.0
                                 rust-windows-core-0.61.2
                                 rust-windows-core-0.62.2
                                 rust-windows-future-0.2.1
                                 rust-windows-implement-0.60.2
                                 rust-windows-interface-0.59.3
                                 rust-windows-link-0.1.3
                                 rust-windows-link-0.2.1
                                 rust-windows-numerics-0.2.0
                                 rust-windows-registry-0.5.3
                                 rust-windows-result-0.3.4
                                 rust-windows-result-0.4.1
                                 rust-windows-strings-0.4.2
                                 rust-windows-strings-0.5.1
                                 rust-windows-sys-0.45.0
                                 rust-windows-sys-0.52.0
                                 rust-windows-sys-0.59.0
                                 rust-windows-sys-0.60.2
                                 rust-windows-sys-0.61.2
                                 rust-windows-targets-0.42.2
                                 rust-windows-targets-0.48.5
                                 rust-windows-targets-0.52.6
                                 rust-windows-targets-0.53.5
                                 rust-windows-threading-0.1.0
                                 rust-windows-aarch64-gnullvm-0.42.2
                                 rust-windows-aarch64-gnullvm-0.48.5
                                 rust-windows-aarch64-gnullvm-0.52.6
                                 rust-windows-aarch64-gnullvm-0.53.1
                                 rust-windows-aarch64-msvc-0.42.2
                                 rust-windows-aarch64-msvc-0.48.5
                                 rust-windows-aarch64-msvc-0.52.6
                                 rust-windows-aarch64-msvc-0.53.1
                                 rust-windows-i686-gnu-0.42.2
                                 rust-windows-i686-gnu-0.48.5
                                 rust-windows-i686-gnu-0.52.6
                                 rust-windows-i686-gnu-0.53.1
                                 rust-windows-i686-gnullvm-0.52.6
                                 rust-windows-i686-gnullvm-0.53.1
                                 rust-windows-i686-msvc-0.42.2
                                 rust-windows-i686-msvc-0.48.5
                                 rust-windows-i686-msvc-0.52.6
                                 rust-windows-i686-msvc-0.53.1
                                 rust-windows-x86-64-gnu-0.42.2
                                 rust-windows-x86-64-gnu-0.48.5
                                 rust-windows-x86-64-gnu-0.52.6
                                 rust-windows-x86-64-gnu-0.53.1
                                 rust-windows-x86-64-gnullvm-0.42.2
                                 rust-windows-x86-64-gnullvm-0.48.5
                                 rust-windows-x86-64-gnullvm-0.52.6
                                 rust-windows-x86-64-gnullvm-0.53.1
                                 rust-windows-x86-64-msvc-0.42.2
                                 rust-windows-x86-64-msvc-0.48.5
                                 rust-windows-x86-64-msvc-0.52.6
                                 rust-windows-x86-64-msvc-0.53.1
                                 rust-winnow-0.6.24
                                 rust-winnow-0.7.14
                                 rust-winsafe-0.0.19
                                 rust-winver-1.0.0
                                 rust-wiremock-0.6.5
                                 rust-wit-bindgen-0.51.0
                                 rust-writeable-0.6.2
                                 rust-wyz-0.5.1
                                 rust-x25519-dalek-2.0.1
                                 rust-x509-cert-0.2.5
                                 rust-x509-parser-0.18.0
                                 rust-xattr-1.6.1
                                 rust-xmlparser-0.13.6
                                 rust-xx-2.5.1
                                 rust-xz2-0.1.7
                                 rust-yansi-1.0.1
                                 rust-yoke-0.8.1
                                 rust-yoke-derive-0.8.1
                                 rust-zerocopy-0.8.37
                                 rust-zerocopy-derive-0.8.37
                                 rust-zerofrom-0.1.6
                                 rust-zerofrom-derive-0.1.6
                                 rust-zeroize-1.8.2
                                 rust-zeroize-derive-1.4.3
                                 rust-zerotrie-0.2.3
                                 rust-zerovec-0.11.5
                                 rust-zerovec-derive-0.11.2
                                 rust-zip-2.4.2
                                 rust-zip-3.0.0
                                 rust-zip-6.0.0
                                 rust-zip-7.2.0
                                 rust-zipsign-api-0.1.5
                                 rust-zlib-rs-0.5.5
                                 rust-zmij-1.0.19
                                 rust-zopfli-0.8.3
                                 rust-zstd-0.13.3
                                 rust-zstd-safe-7.2.4
                                 rust-zstd-sys-2.0.16+zstd.1.5.7))
                     (pixi =>
                           (list rust-addr2line-0.25.1
                            rust-adler2-2.0.1
                            rust-aes-0.8.4
                            rust-ahash-0.8.12
                            rust-aho-corasick-1.1.4
                            rust-allocator-api2-0.2.21
                            rust-ambient-id-0.0.10
                            rust-android-system-properties-0.1.5
                            rust-ansi-str-0.9.0
                            rust-ansitok-0.3.0
                            rust-anstream-0.6.21
                            rust-anstyle-1.0.13
                            rust-anstyle-parse-0.2.7
                            rust-anstyle-query-1.1.5
                            rust-anstyle-wincon-3.0.11
                            rust-anyhow-1.0.102
                            rust-arbitrary-1.4.2
                            rust-arborium-2.13.0
                            rust-arborium-highlight-2.13.0
                            rust-arborium-sysroot-2.13.0
                            rust-arborium-theme-2.13.0
                            rust-arborium-toml-2.13.0
                            rust-arborium-tree-sitter-2.13.0
                            rust-archspec-0.1.3
                            rust-arcstr-1.2.0
                            rust-arraydeque-0.5.1
                            rust-arrayvec-0.7.6
                            rust-assert-matches-1.5.0
                            rust-astral-tokio-tar-0.5.6
                            rust-astral-async-zip-0.0.17
                            rust-async-broadcast-0.7.2
                            rust-async-channel-2.5.0
                            rust-async-compression-0.4.19
                            rust-async-executor-1.14.0
                            rust-async-fd-lock-0.2.0
                            rust-async-fs-2.2.0
                            rust-async-io-2.6.0
                            rust-async-lock-3.4.2
                            rust-async-once-cell-0.5.4
                            rust-async-process-2.5.0
                            rust-async-recursion-1.1.1
                            rust-async-signal-0.2.13
                            rust-async-spooled-tempfile-0.1.0
                            rust-async-task-4.7.1
                            rust-async-trait-0.1.89
                            rust-async-http-range-reader-0.9.1
                            rust-async-zip-0.0.17.285e487
                            rust-atomic-waker-1.1.2
                            rust-autocfg-1.5.0
                            rust-aws-config-1.8.13
                            rust-aws-credential-types-1.2.11
                            rust-aws-lc-rs-1.16.1
                            rust-aws-lc-sys-0.38.0
                            rust-aws-runtime-1.6.0
                            rust-aws-sdk-s3-1.119.0
                            rust-aws-sdk-signin-1.4.0
                            rust-aws-sdk-sso-1.93.0
                            rust-aws-sdk-ssooidc-1.95.0
                            rust-aws-sdk-sts-1.97.0
                            rust-aws-sigv4-1.3.8
                            rust-aws-smithy-async-1.2.11
                            rust-aws-smithy-checksums-0.63.12
                            rust-aws-smithy-eventstream-0.60.18
                            rust-aws-smithy-http-0.62.6
                            rust-aws-smithy-http-0.63.3
                            rust-aws-smithy-http-client-1.1.9
                            rust-aws-smithy-json-0.61.9
                            rust-aws-smithy-json-0.62.3
                            rust-aws-smithy-observability-0.2.4
                            rust-aws-smithy-query-0.60.13
                            rust-aws-smithy-runtime-1.10.0
                            rust-aws-smithy-runtime-api-1.11.3
                            rust-aws-smithy-types-1.4.3
                            rust-aws-smithy-xml-0.60.13
                            rust-aws-types-1.3.11
                            rust-axum-0.8.8
                            rust-axum-core-0.5.6
                            rust-backon-1.6.0
                            rust-backtrace-0.3.76
                            rust-backtrace-ext-0.2.1
                            rust-base16ct-0.1.1
                            rust-base16ct-0.2.0
                            rust-base64-0.21.7
                            rust-base64-0.22.1
                            rust-base64-simd-0.8.0
                            rust-base64ct-1.8.3
                            rust-bincode-1.3.3
                            rust-bisection-0.1.0
                            rust-bit-set-0.8.0
                            rust-bit-vec-0.8.0
                            rust-bitflags-1.3.2
                            rust-bitflags-2.11.0
                            rust-bitvec-1.0.1
                            rust-blake2-0.10.6
                            rust-block-buffer-0.10.4
                            rust-block-padding-0.3.3
                            rust-block2-0.6.2
                            rust-blocking-1.6.2
                            rust-boxcar-0.2.14
                            rust-bstr-1.12.1
                            rust-bumpalo-3.20.1
                            rust-bytecheck-0.8.2
                            rust-bytecheck-derive-0.8.2
                            rust-byteorder-1.5.0
                            rust-bytes-1.11.1
                            rust-bytes-utils-0.1.4
                            rust-bzip2-0.5.2
                            rust-bzip2-0.6.1
                            rust-bzip2-sys-0.1.13+1.0.8
                            rust-cacache-13.1.0
                            rust-cache-control-0.2.0
                            rust-cargo-util-0.2.25
                            rust-cargo-toml-0.22.3
                            rust-cbc-0.1.2
                            rust-cc-1.2.56
                            rust-cesu8-1.1.0
                            rust-cfg-if-0.1.10
                            rust-cfg-if-1.0.4
                            rust-cfg-aliases-0.2.1
                            rust-chacha20-0.10.0
                            rust-charset-0.1.5
                            rust-chrono-0.4.43
                            rust-cipher-0.4.4
                            rust-clap-4.5.59
                            rust-clap-verbosity-flag-3.0.4
                            rust-clap-builder-4.5.59
                            rust-clap-complete-4.5.66
                            rust-clap-complete-nushell-4.5.10
                            rust-clap-derive-4.5.55
                            rust-clap-lex-1.0.0
                            rust-cmake-0.1.57
                            rust-cmpv2-0.2.0
                            rust-cms-0.2.3
                            rust-coalesced-map-0.1.2
                            rust-colorchoice-1.0.4
                            rust-combine-4.6.7
                            rust-comfy-table-7.2.2
                            rust-concurrent-queue-2.5.0
                            rust-configparser-3.1.0
                            rust-console-0.15.11
                            rust-console-0.16.2
                            rust-console-api-0.9.0
                            rust-console-subscriber-0.5.0
                            rust-const-oid-0.9.6
                            rust-const-random-0.1.18
                            rust-const-random-macro-0.1.16
                            rust-content-inspector-0.2.4
                            rust-core-foundation-0.9.4
                            rust-core-foundation-0.10.1
                            rust-core-foundation-sys-0.8.7
                            rust-cpufeatures-0.2.17
                            rust-cpufeatures-0.3.0
                            rust-crc-3.3.0
                            rust-crc-catalog-2.4.0
                            rust-crc-fast-1.6.0
                            rust-crc32c-0.6.8
                            rust-crc32fast-1.5.0
                            rust-crmf-0.2.0
                            rust-crossbeam-channel-0.5.15
                            rust-crossbeam-deque-0.8.6
                            rust-crossbeam-epoch-0.9.18
                            rust-crossbeam-utils-0.8.21
                            rust-crossterm-0.29.0
                            rust-crossterm-winapi-0.9.1
                            rust-crunchy-0.2.4
                            rust-crypto-bigint-0.4.9
                            rust-crypto-bigint-0.5.5
                            rust-crypto-common-0.1.7
                            rust-csv-1.4.0
                            rust-csv-core-0.1.13
                            rust-ctrlc-3.5.2
                            rust-curve25519-dalek-4.1.3
                            rust-curve25519-dalek-derive-0.1.1
                            rust-darling-0.21.3
                            rust-darling-core-0.21.3
                            rust-darling-macro-0.21.3
                            rust-dashmap-6.1.0
                            rust-data-encoding-2.10.0
                            rust-dbus-0.9.10
                            rust-dbus-secret-service-4.1.0
                            rust-deno-error-0.7.3
                            rust-deno-error-macro-0.7.3
                            rust-deno-path-util-0.6.4
                            rust-deno-task-shell-0.29.0
                            rust-der-0.6.1
                            rust-der-0.7.10
                            rust-der-derive-0.7.3
                            rust-deranged-0.5.6
                            rust-derive-arbitrary-1.4.2
                            rust-derive-more-2.1.1
                            rust-derive-more-impl-2.1.1
                            rust-deunicode-1.6.2
                            rust-dialoguer-0.12.0
                            rust-digest-0.10.7
                            rust-dirs-6.0.0
                            rust-dirs-sys-0.5.0
                            rust-dispatch2-0.3.0
                            rust-displaydoc-0.2.5
                            rust-dlmalloc-0.2.12
                            rust-dlv-list-0.5.2
                            rust-doc-comment-0.3.4
                            rust-document-features-0.2.12
                            rust-dunce-1.0.5
                            rust-dyn-clone-1.0.20
                            rust-ecdsa-0.14.8
                            rust-ecdsa-0.16.9
                            rust-ed25519-2.2.3
                            rust-ed25519-dalek-2.2.0
                            rust-either-1.15.0
                            rust-elliptic-curve-0.12.3
                            rust-elliptic-curve-0.13.8
                            rust-elsa-1.11.2
                            rust-encode-unicode-1.0.0
                            rust-encoding-rs-0.8.35
                            rust-encoding-rs-io-0.1.7
                            rust-endi-1.1.1
                            rust-enum-as-inner-0.6.1
                            rust-enum-dispatch-0.3.13
                            rust-enumflags2-0.7.12
                            rust-enumflags2-derive-0.7.12
                            rust-env-home-0.1.0
                            rust-equivalent-1.0.2
                            rust-erased-serde-0.4.9
                            rust-errno-0.3.14
                            rust-etcetera-0.10.0
                            rust-event-listener-5.4.1
                            rust-event-listener-strategy-0.5.4
                            rust-fake-4.4.0
                            rust-fancy-regex-0.16.2
                            rust-fastrand-2.3.0
                            rust-ff-0.12.1
                            rust-ff-0.13.1
                            rust-fiat-crypto-0.2.9
                            rust-file-url-0.2.7
                            rust-filetime-0.2.27
                            rust-find-msvc-tools-0.1.9
                            rust-fixedbitset-0.5.7
                            rust-flagset-0.4.7
                            rust-flate2-1.1.9
                            rust-flickzeug-0.5.1
                            rust-float-cmp-0.10.0
                            rust-fnv-1.0.7
                            rust-foldhash-0.1.5
                            rust-foldhash-0.2.0
                            rust-foreign-types-0.3.2
                            rust-foreign-types-shared-0.1.1
                            rust-form-urlencoded-1.2.2
                            rust-fs-err-3.3.0
                            rust-fs2-0.4.3
                            rust-fs4-0.13.1
                            rust-fs-extra-1.3.0
                            rust-fslock-0.2.1
                            rust-funty-2.0.0
                            rust-futures-0.3.32
                            rust-futures-channel-0.3.32
                            rust-futures-core-0.3.32
                            rust-futures-executor-0.3.32
                            rust-futures-io-0.3.32
                            rust-futures-lite-2.6.1
                            rust-futures-macro-0.3.32
                            rust-futures-sink-0.3.32
                            rust-futures-task-0.3.32
                            rust-futures-timer-3.0.3
                            rust-futures-util-0.3.32
                            rust-generic-array-0.14.7
                            rust-getrandom-0.2.17
                            rust-getrandom-0.3.4
                            rust-getrandom-0.4.1
                            rust-gimli-0.32.3
                            rust-glob-0.3.3
                            rust-globset-0.4.18
                            rust-globwalk-0.9.1
                            rust-gloo-net-0.6.0
                            rust-gloo-timers-0.2.6
                            rust-gloo-timers-0.3.0
                            rust-gloo-utils-0.2.0
                            rust-goblin-0.10.5
                            rust-google-cloud-auth-1.6.0
                            rust-google-cloud-gax-1.7.0
                            rust-google-cloud-rpc-1.2.0
                            rust-google-cloud-wkt-1.2.1
                            rust-group-0.12.1
                            rust-group-0.13.0
                            rust-h2-0.4.13
                            rust-halfbrown-0.4.0
                            rust-hashbrown-0.12.3
                            rust-hashbrown-0.14.5
                            rust-hashbrown-0.15.5
                            rust-hashbrown-0.16.1
                            rust-hashlink-0.10.0
                            rust-hdrhistogram-7.5.4
                            rust-heck-0.5.0
                            rust-hermit-abi-0.5.2
                            rust-hex-0.4.3
                            rust-hkdf-0.12.4
                            rust-hmac-0.12.1
                            rust-home-0.5.12
                            rust-html-escape-0.2.13
                            rust-http-0.2.12
                            rust-http-1.4.0
                            rust-http-body-0.4.6
                            rust-http-body-1.0.1
                            rust-http-body-util-0.1.3
                            rust-http-cache-0.21.0
                            rust-http-cache-reqwest-0.16.0
                            rust-http-cache-semantics-2.1.1
                            rust-http-content-range-0.2.4
                            rust-http-serde-2.1.1
                            rust-httparse-1.10.1
                            rust-httpdate-1.0.3
                            rust-human-bytes-0.4.3
                            rust-humansize-2.1.3
                            rust-humantime-2.3.0
                            rust-hyper-0.14.32
                            rust-hyper-1.8.1
                            rust-hyper-rustls-0.27.7
                            rust-hyper-timeout-0.5.2
                            rust-hyper-tls-0.6.0
                            rust-hyper-util-0.1.20
                            rust-iana-time-zone-0.1.65
                            rust-iana-time-zone-haiku-0.1.2
                            rust-icu-collections-2.1.1
                            rust-icu-locale-core-2.1.1
                            rust-icu-normalizer-2.1.1
                            rust-icu-normalizer-data-2.1.1
                            rust-icu-properties-2.1.2
                            rust-icu-properties-data-2.1.2
                            rust-icu-provider-2.1.1
                            rust-id-arena-2.3.0
                            rust-ident-case-1.0.1
                            rust-idna-1.1.0
                            rust-idna-adapter-1.2.1
                            rust-ignore-0.4.25
                            rust-indexmap-1.9.3
                            rust-indexmap-2.13.0
                            rust-indicatif-0.18.4
                            rust-indoc-2.0.7
                            rust-inout-0.1.4
                            rust-insta-1.46.3
                            rust-instant-0.1.13
                            rust-ipnet-2.11.0
                            rust-iri-string-0.7.10
                            rust-is-docker-0.2.0
                            rust-is-wsl-0.4.0
                            rust-is-ci-1.2.0
                            rust-is-executable-1.0.5
                            rust-is-terminal-polyfill-1.70.2
                            rust-itertools-0.10.5
                            rust-itertools-0.12.1
                            rust-itertools-0.13.0
                            rust-itertools-0.14.0
                            rust-itoa-1.0.17
                            rust-jiff-0.2.20
                            rust-jiff-static-0.2.20
                            rust-jiff-tzdb-0.1.5
                            rust-jiff-tzdb-platform-0.1.3
                            rust-jni-0.21.1
                            rust-jni-sys-0.3.0
                            rust-jobserver-0.1.34
                            rust-js-sys-0.3.85
                            rust-json-patch-4.1.0
                            rust-jsonptr-0.7.1
                            rust-jsonrpc-core-18.0.0
                            rust-jsonrpc-http-server-18.0.0
                            rust-jsonrpc-server-utils-18.0.0
                            rust-jsonrpc-stdio-server-18.0.0
                            rust-jsonrpsee-0.26.0
                            rust-jsonrpsee-client-transport-0.26.0
                            rust-jsonrpsee-core-0.26.0
                            rust-jsonrpsee-http-client-0.26.0
                            rust-jsonrpsee-types-0.26.0
                            rust-jsonrpsee-wasm-client-0.26.0
                            rust-jsonrpsee-ws-client-0.26.0
                            rust-junction-1.4.1
                            rust-keyring-3.6.3
                            rust-known-folders-1.4.0
                            rust-lazy-regex-3.6.0
                            rust-lazy-regex-proc-macros-3.6.0
                            rust-lazy-static-1.5.0
                            rust-leb128fmt-0.1.0
                            rust-libbz2-rs-sys-0.2.2
                            rust-libc-0.2.180
                            rust-libdbus-sys-0.2.7
                            rust-libloading-0.9.0
                            rust-libm-0.2.16
                            rust-libmimalloc-sys-0.1.44
                            rust-libredox-0.1.12
                            rust-line-ending-1.5.1
                            rust-linked-hash-map-0.5.6
                            rust-linux-raw-sys-0.4.15
                            rust-linux-raw-sys-0.11.0
                            rust-litemap-0.8.1
                            rust-litrs-1.0.0
                            rust-lock-api-0.4.14
                            rust-log-0.4.29
                            rust-lru-0.12.5
                            rust-lru-slab-0.1.2
                            rust-lzma-rs-0.3.0
                            rust-lzma-rust2-0.15.7
                            rust-lzma-sys-0.1.20
                            rust-mailparse-0.16.1
                            rust-marked-yaml-0.8.0
                            rust-matchers-0.1.0
                            rust-matchit-0.8.4
                            rust-md-5-0.10.6
                            rust-memchr-2.8.0
                            rust-memmap2-0.5.10
                            rust-memmap2-0.9.10
                            rust-memoffset-0.9.1
                            rust-miette-5.10.0
                            rust-miette-7.6.0
                            rust-miette-arborium-2.6.1
                            rust-miette-derive-5.10.0
                            rust-miette-derive-7.6.0
                            rust-mimalloc-0.1.48
                            rust-mime-0.3.17
                            rust-mime-guess-2.0.5
                            rust-minijinja-2.15.1
                            rust-minimal-lexical-0.2.1
                            rust-miniz-oxide-0.8.9
                            rust-mio-1.1.1
                            rust-miow-0.6.1
                            rust-monch-0.5.0
                            rust-munge-0.4.7
                            rust-munge-macro-0.4.7
                            rust-nanoid-0.4.0
                            rust-native-tls-0.2.18
                            rust-net2-0.2.39
                            rust-netrc-rs-0.1.2
                            rust-nix-0.29.0
                            rust-nix-0.30.1
                            rust-nix-0.31.1
                            rust-nom-7.1.3
                            rust-nom-8.0.0
                            rust-nom-language-0.1.0
                            rust-ntapi-0.4.3
                            rust-nu-ansi-term-0.46.0
                            rust-nu-ansi-term-0.50.3
                            rust-num-0.4.3
                            rust-num-bigint-0.4.6
                            rust-num-bigint-dig-0.8.6
                            rust-num-complex-0.4.6
                            rust-num-conv-0.2.0
                            rust-num-integer-0.1.46
                            rust-num-iter-0.1.45
                            rust-num-rational-0.4.2
                            rust-num-traits-0.2.19
                            rust-num-cpus-1.17.0
                            rust-oauth2-5.0.0
                            rust-objc2-0.6.3
                            rust-objc2-core-foundation-0.3.2
                            rust-objc2-encode-4.1.0
                            rust-objc2-io-kit-0.3.2
                            rust-object-0.37.3
                            rust-once-cell-1.21.3
                            rust-once-cell-polyfill-1.70.2
                            rust-open-5.3.3
                            rust-opendal-0.54.1
                            rust-openidconnect-4.0.1
                            rust-openssl-0.10.75
                            rust-openssl-macros-0.1.1
                            rust-openssl-probe-0.2.1
                            rust-openssl-sys-0.9.111
                            rust-option-ext-0.2.0
                            rust-ordered-float-2.10.1
                            rust-ordered-multimap-0.7.3
                            rust-ordered-stream-0.2.0
                            rust-ordermap-1.1.0
                            rust-os-str-bytes-6.6.1
                            rust-outref-0.5.2
                            rust-overload-0.1.1
                            rust-owo-colors-4.2.3
                            rust-p256-0.11.1
                            rust-p256-0.13.2
                            rust-p384-0.13.1
                            rust-parking-2.2.1
                            rust-parking-lot-0.11.2
                            rust-parking-lot-0.12.5
                            rust-parking-lot-core-0.8.6
                            rust-parking-lot-core-0.9.12
                            rust-path-dedot-3.1.1
                            rust-path-slash-0.2.1
                            rust-path-resolver-0.2.5
                            rust-pathdiff-0.2.3
                            rust-pem-3.0.6
                            rust-pem-rfc7468-0.7.0
                            rust-pep440-rs-0.7.3
                            rust-pep508-rs-0.9.2
                            rust-percent-encoding-2.3.2
                            rust-pest-2.8.6
                            rust-pest-derive-2.8.6
                            rust-pest-generator-2.8.6
                            rust-pest-meta-2.8.6
                            rust-petgraph-0.8.3
                            rust-pin-project-1.1.10
                            rust-pin-project-internal-1.1.10
                            rust-pin-project-lite-0.2.16
                            rust-pin-utils-0.1.0
                            rust-piper-0.2.4
                            rust-pkcs1-0.7.5
                            rust-pkcs8-0.9.0
                            rust-pkcs8-0.10.2
                            rust-pkg-config-0.3.32
                            rust-plain-0.2.3
                            rust-plist-1.8.0
                            rust-polling-3.11.0
                            rust-portable-atomic-1.13.1
                            rust-portable-atomic-util-0.2.5
                            rust-potential-utf-0.1.4
                            rust-powerfmt-0.2.0
                            rust-ppmd-rust-1.4.0
                            rust-ppv-lite86-0.2.21
                            rust-prettyplease-0.2.37
                            rust-primeorder-0.13.6
                            rust-priority-queue-2.7.0
                            rust-proc-macro-crate-3.4.0
                            rust-proc-macro2-1.0.106
                            rust-procfs-0.17.0
                            rust-procfs-core-0.17.0
                            rust-proptest-1.10.0
                            rust-prost-0.14.3
                            rust-prost-derive-0.14.3
                            rust-prost-types-0.14.3
                            rust-ptr-meta-0.3.1
                            rust-ptr-meta-derive-0.3.1
                            rust-pubgrub-0.3.0.d8efd77
                            rust-purl-0.1.6
                            rust-pyproject-toml-0.13.7
                            rust-quick-error-1.2.3
                            rust-quick-xml-0.37.5
                            rust-quick-xml-0.38.4
                            rust-quinn-0.11.9
                            rust-quinn-proto-0.11.13
                            rust-quinn-udp-0.5.14
                            rust-quote-1.0.44
                            rust-quoted-printable-0.5.1
                            rust-r-efi-5.3.0
                            rust-radium-0.7.0
                            rust-rancor-0.1.1
                            rust-rand-0.8.5
                            rust-rand-0.9.2
                            rust-rand-0.10.0
                            rust-rand-chacha-0.3.1
                            rust-rand-chacha-0.9.0
                            rust-rand-core-0.6.4
                            rust-rand-core-0.9.5
                            rust-rand-core-0.10.0
                            rust-rand-xorshift-0.4.0
                            rust-rattler-0.39.15
                            rust-rattler-build-core-0.1.0
                            rust-rattler-build-jinja-0.1.0
                            rust-rattler-build-networking-0.1.0
                            rust-rattler-build-recipe-0.1.0
                            rust-rattler-build-script-0.1.0
                            rust-rattler-build-source-cache-0.1.0
                            rust-rattler-build-types-0.1.0
                            rust-rattler-build-variant-config-0.1.0
                            rust-rattler-build-yaml-parser-0.1.0
                            rust-rattler-cache-0.6.14
                            rust-rattler-conda-types-0.43.5
                            rust-rattler-config-0.3.2
                            rust-rattler-digest-1.2.2
                            rust-rattler-git-0.1.0
                            rust-rattler-index-0.27.16
                            rust-rattler-lock-0.26.16
                            rust-rattler-macros-1.0.12
                            rust-rattler-menuinst-0.2.49
                            rust-rattler-networking-0.26.2
                            rust-rattler-package-streaming-0.24.2
                            rust-rattler-prefix-guard-0.1.0
                            rust-rattler-pty-0.2.9
                            rust-rattler-redaction-0.1.13
                            rust-rattler-repodata-gateway-0.26.2
                            rust-rattler-s3-0.1.25
                            rust-rattler-shell-0.26.2
                            rust-rattler-solve-4.2.6
                            rust-rattler-upload-0.4.15
                            rust-rattler-virtual-packages-2.3.11
                            rust-rayon-1.11.0
                            rust-rayon-core-1.13.0
                            rust-redox-syscall-0.2.16
                            rust-redox-syscall-0.5.18
                            rust-redox-syscall-0.7.1
                            rust-redox-users-0.5.2
                            rust-ref-cast-1.0.25
                            rust-ref-cast-impl-1.0.25
                            rust-reflink-copy-0.1.28
                            rust-regex-1.12.3
                            rust-regex-automata-0.1.10
                            rust-regex-automata-0.4.14
                            rust-regex-lite-0.1.9
                            rust-regex-syntax-0.6.29
                            rust-regex-syntax-0.8.9
                            rust-relative-path-1.9.3
                            rust-rend-0.5.3
                            rust-reqsign-0.16.5
                            rust-reqsign-0.18.1
                            rust-reqsign-aws-v4-2.0.2
                            rust-reqsign-command-execute-tokio-2.0.2
                            rust-reqsign-core-2.0.2
                            rust-reqsign-file-read-tokio-2.0.2
                            rust-reqsign-http-send-reqwest-2.0.1
                            rust-reqwest-0.12.28
                            rust-reqwest-0.13.2
                            rust-reqwest-middleware-0.4.2.7650ed7
                            rust-reqwest-retry-0.7.0.7650ed7
                            rust-reqwest-retry-0.8.0
                            rust-resolvo-0.10.2
                            rust-retry-policies-0.4.0
                            rust-retry-policies-0.5.1
                            rust-rfc6979-0.3.1
                            rust-rfc6979-0.4.0
                            rust-ring-0.17.14
                            rust-rkyv-0.8.15
                            rust-rkyv-derive-0.8.15
                            rust-rlimit-0.11.0
                            rust-rmp-0.8.15
                            rust-rmp-serde-1.3.1
                            rust-rsa-0.9.10
                            rust-rstest-0.26.1
                            rust-rstest-macros-0.26.1
                            rust-rust-ini-0.21.3
                            rust-rust-netrc-0.1.2
                            rust-rustc-demangle-0.1.27
                            rust-rustc-hash-2.1.1
                            rust-rustc-version-0.4.1
                            rust-rustix-0.38.44
                            rust-rustix-1.1.3
                            rust-rustls-0.23.36
                            rust-rustls-native-certs-0.8.3
                            rust-rustls-pki-types-1.14.0
                            rust-rustls-platform-verifier-0.5.3
                            rust-rustls-platform-verifier-0.6.2
                            rust-rustls-platform-verifier-android-0.1.1
                            rust-rustls-webpki-0.103.9
                            rust-rustversion-1.0.22
                            rust-rusty-fork-0.3.1
                            rust-ryu-1.0.23
                            rust-ryu-js-1.0.2
                            rust-same-file-1.0.6
                            rust-schannel-0.1.28
                            rust-schemars-0.9.0
                            rust-schemars-1.2.1
                            rust-schemars-derive-1.2.1
                            rust-scopeguard-1.2.0
                            rust-scroll-0.13.0
                            rust-scroll-derive-0.13.1
                            rust-seahash-4.1.0
                            rust-sec1-0.3.0
                            rust-sec1-0.7.3
                            rust-secrecy-0.10.3
                            rust-secret-service-4.0.0
                            rust-secret-service-5.1.0
                            rust-security-framework-2.11.1
                            rust-security-framework-3.6.0
                            rust-security-framework-sys-2.16.0
                            rust-self-replace-1.5.0
                            rust-self-cell-1.2.2
                            rust-semver-1.0.27
                            rust-send-wrapper-0.4.0
                            rust-serde-1.0.228
                            rust-serde-untagged-0.1.9
                            rust-serde-value-0.7.0
                            rust-serde-bytes-0.11.19
                            rust-serde-core-1.0.228
                            rust-serde-derive-1.0.228
                            rust-serde-derive-internals-0.29.1
                            rust-serde-ignored-0.1.14
                            rust-serde-json-1.0.149
                            rust-serde-json-canonicalizer-0.3.2
                            rust-serde-path-to-error-0.1.20
                            rust-serde-plain-1.0.2
                            rust-serde-repr-0.1.20
                            rust-serde-spanned-1.0.4
                            rust-serde-urlencoded-0.7.1
                            rust-serde-with-3.16.1
                            rust-serde-with-macros-3.16.1
                            rust-serde-yaml-0.9.34+deprecated
                            rust-sevenz-rust2-0.20.1
                            rust-sha-1-0.10.1
                            rust-sha1-0.10.6
                            rust-sha2-0.10.9
                            rust-sha2-asm-0.6.4
                            rust-sharded-slab-0.1.7
                            rust-shell-escape-0.1.5
                            rust-shell-words-1.1.1
                            rust-shellexpand-3.1.1
                            rust-shlex-1.3.0
                            rust-signal-hook-0.3.18
                            rust-signal-hook-registry-1.4.8
                            rust-signature-1.6.4
                            rust-signature-2.2.0
                            rust-sigstore-bundle-0.6.3
                            rust-sigstore-crypto-0.6.3
                            rust-sigstore-fulcio-0.6.3
                            rust-sigstore-merkle-0.6.3
                            rust-sigstore-oidc-0.6.3
                            rust-sigstore-rekor-0.6.3
                            rust-sigstore-sign-0.6.3
                            rust-sigstore-trust-root-0.6.3
                            rust-sigstore-tsa-0.6.3
                            rust-sigstore-types-0.6.3
                            rust-sigstore-verify-0.6.3
                            rust-simd-adler32-0.3.8
                            rust-simd-json-0.17.0
                            rust-simdutf8-0.1.5
                            rust-similar-2.7.0
                            rust-similar-asserts-1.7.0
                            rust-simple-spawn-blocking-1.1.0
                            rust-slab-0.4.12
                            rust-slotmap-1.1.1
                            rust-smallvec-1.15.1
                            rust-smawk-0.3.2
                            rust-socket2-0.5.10
                            rust-socket2-0.6.2
                            rust-soketto-0.8.1
                            rust-spdx-0.10.9
                            rust-spdx-0.12.0
                            rust-spin-0.9.8
                            rust-spki-0.6.0
                            rust-spki-0.7.3
                            rust-ssri-9.2.0
                            rust-stable-deref-trait-1.2.1
                            rust-static-assertions-1.1.0
                            rust-streaming-iterator-0.1.9
                            rust-strsim-0.11.1
                            rust-strum-0.27.2
                            rust-strum-0.28.0
                            rust-strum-macros-0.27.2
                            rust-strum-macros-0.28.0
                            rust-subtle-2.6.1
                            rust-superslice-1.0.0
                            rust-supports-color-3.0.2
                            rust-supports-hyperlinks-3.2.0
                            rust-supports-unicode-3.0.0
                            rust-syn-2.0.116
                            rust-sync-wrapper-1.0.2
                            rust-synstructure-0.13.2
                            rust-sys-info-0.9.1
                            rust-sys-traits-0.1.24
                            rust-sys-traits-macros-0.1.0
                            rust-sysctl-0.5.5
                            rust-sysinfo-0.37.2
                            rust-system-configuration-0.7.0
                            rust-system-configuration-sys-0.6.0
                            rust-tabwriter-1.4.1
                            rust-tap-1.0.1
                            rust-tar-0.4.44
                            rust-target-lexicon-0.13.5
                            rust-temp-env-0.3.6
                            rust-tempfile-3.25.0
                            rust-terminal-size-0.4.3
                            rust-text-stub-library-0.9.0
                            rust-text-trees-0.1.2
                            rust-textwrap-0.16.2
                            rust-thiserror-1.0.69
                            rust-thiserror-2.0.18
                            rust-thiserror-impl-1.0.69
                            rust-thiserror-impl-2.0.18
                            rust-thread-local-1.1.9
                            rust-tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
                            rust-tikv-jemallocator-0.6.1
                            rust-time-0.3.47
                            rust-time-core-0.1.8
                            rust-time-macros-0.2.27
                            rust-tiny-keccak-2.0.2
                            rust-tinystr-0.8.2
                            rust-tinyvec-1.10.0
                            rust-tinyvec-macros-0.1.1
                            rust-tl-0.7.8.6e25b2e
                            rust-tls-codec-0.4.2
                            rust-tls-codec-derive-0.4.2
                            rust-tokio-1.49.0
                            rust-tokio-macros-2.6.0
                            rust-tokio-native-tls-0.3.1
                            rust-tokio-rustls-0.26.4
                            rust-tokio-stream-0.1.18
                            rust-tokio-util-0.6.10
                            rust-tokio-util-0.7.18
                            rust-toml-0.9.12+spec-1.1.0
                            rust-toml-span-0.6.0
                            rust-toml-datetime-0.7.5+spec-1.1.0
                            rust-toml-edit-0.23.10+spec-1.0.0
                            rust-toml-parser-1.0.9+spec-1.1.0
                            rust-toml-writer-1.0.6+spec-1.1.0
                            rust-tonic-0.14.4
                            rust-tonic-prost-0.14.4
                            rust-tower-0.5.3
                            rust-tower-http-0.6.8
                            rust-tower-layer-0.3.3
                            rust-tower-service-0.3.3
                            rust-tracing-0.1.44
                            rust-tracing-attributes-0.1.31
                            rust-tracing-core-0.1.36
                            rust-tracing-log-0.2.0
                            rust-tracing-serde-0.2.0
                            rust-tracing-subscriber-0.3.19
                            rust-tracing-test-0.2.6
                            rust-tracing-test-macro-0.2.6
                            rust-tree-sitter-language-0.1.7
                            rust-try-lock-0.2.5
                            rust-typed-path-0.12.3
                            rust-typeid-1.0.3
                            rust-typenum-1.19.0
                            rust-ucd-trie-0.1.7
                            rust-uds-windows-1.1.0
                            rust-unarray-0.1.4
                            rust-unicase-2.9.0
                            rust-unicode-ident-1.0.24
                            rust-unicode-linebreak-0.1.5
                            rust-unicode-normalization-0.1.25
                            rust-unicode-segmentation-1.12.0
                            rust-unicode-width-0.1.14
                            rust-unicode-width-0.2.2
                            rust-unicode-xid-0.2.6
                            rust-unit-prefix-0.5.2
                            rust-unsafe-libyaml-0.2.11
                            rust-unscanny-0.1.0
                            rust-untrusted-0.7.1
                            rust-untrusted-0.9.0
                            rust-url-2.5.8
                            rust-urlencoding-2.1.3
                            rust-utf8-width-0.1.8
                            rust-utf8-iter-1.0.4
                            rust-utf8parse-0.2.2
                            rust-uuid-1.21.0
                            rust-uv-auth-0.0.1.d5f3933
                            rust-uv-build-backend-0.1.0.d5f3933
                            rust-uv-build-frontend-0.0.1.d5f3933
                            rust-uv-cache-0.0.1.d5f3933
                            rust-uv-cache-info-0.0.1.d5f3933
                            rust-uv-cache-key-0.0.1.d5f3933
                            rust-uv-client-0.0.1.d5f3933
                            rust-uv-configuration-0.0.1.d5f3933
                            rust-uv-console-0.0.1.d5f3933
                            rust-uv-dirs-0.0.1.d5f3933
                            rust-uv-dispatch-0.0.1.d5f3933
                            rust-uv-distribution-0.0.1.d5f3933
                            rust-uv-distribution-filename-0.0.1.d5f3933
                            rust-uv-distribution-types-0.0.1.d5f3933
                            rust-uv-extract-0.0.1.d5f3933
                            rust-uv-flags-0.0.1.d5f3933
                            rust-uv-fs-0.0.1.d5f3933
                            rust-uv-git-0.0.1.d5f3933
                            rust-uv-git-types-0.0.1.d5f3933
                            rust-uv-globfilter-0.1.0.d5f3933
                            rust-uv-install-wheel-0.0.1.d5f3933
                            rust-uv-installer-0.0.1.d5f3933
                            rust-uv-keyring-0.0.1.d5f3933
                            rust-uv-macros-0.0.1.d5f3933
                            rust-uv-metadata-0.1.0.d5f3933
                            rust-uv-normalize-0.0.1.d5f3933
                            rust-uv-once-map-0.0.1.d5f3933
                            rust-uv-options-metadata-0.0.1.d5f3933
                            rust-uv-pep440-0.7.0.d5f3933
                            rust-uv-pep508-0.6.0.d5f3933
                            rust-uv-platform-0.0.1.d5f3933
                            rust-uv-platform-tags-0.0.1.d5f3933
                            rust-uv-preview-0.0.1.d5f3933
                            rust-uv-pypi-types-0.0.1.d5f3933
                            rust-uv-python-0.0.1.d5f3933
                            rust-uv-redacted-0.0.1.d5f3933
                            rust-uv-requirements-0.1.0.d5f3933
                            rust-uv-requirements-txt-0.0.1.d5f3933
                            rust-uv-resolver-0.0.1.d5f3933
                            rust-uv-scripts-0.0.1.d5f3933
                            rust-uv-settings-0.0.1.d5f3933
                            rust-uv-shell-0.0.1.d5f3933
                            rust-uv-small-str-0.0.1.d5f3933
                            rust-uv-state-0.0.1.d5f3933
                            rust-uv-static-0.0.1.d5f3933
                            rust-uv-torch-0.1.0.d5f3933
                            rust-uv-trampoline-builder-0.0.1.d5f3933
                            rust-uv-types-0.0.1.d5f3933
                            rust-uv-version-0.9.5.d5f3933
                            rust-uv-virtualenv-0.0.4.d5f3933
                            rust-uv-warnings-0.0.1.d5f3933
                            rust-uv-workspace-0.0.1.d5f3933
                            rust-valuable-0.1.1
                            rust-value-trait-0.12.1
                            rust-vcpkg-0.2.15
                            rust-version-ranges-0.1.1.d8efd77
                            rust-version-check-0.9.5
                            rust-vsimd-0.8.0
                            rust-vt100-0.16.2
                            rust-vte-0.14.1
                            rust-vte-0.15.0
                            rust-wait-timeout-0.2.1
                            rust-walkdir-2.5.0
                            rust-want-0.3.1
                            rust-wasi-0.11.1+wasi-snapshot-preview1
                            rust-wasip2-1.0.2+wasi-0.2.9
                            rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                            rust-wasm-bindgen-0.2.108
                            rust-wasm-bindgen-futures-0.4.58
                            rust-wasm-bindgen-macro-0.2.108
                            rust-wasm-bindgen-macro-support-0.2.108
                            rust-wasm-bindgen-shared-0.2.108
                            rust-wasm-encoder-0.244.0
                            rust-wasm-metadata-0.244.0
                            rust-wasm-streams-0.4.2
                            rust-wasmparser-0.244.0
                            rust-wasmtimer-0.4.3
                            rust-web-sys-0.3.85
                            rust-web-time-1.1.0
                            rust-webpki-root-certs-0.26.11
                            rust-webpki-root-certs-1.0.6
                            rust-webpki-roots-1.0.6
                            rust-which-8.0.0
                            rust-winapi-0.3.9
                            rust-winapi-i686-pc-windows-gnu-0.4.0
                            rust-winapi-util-0.1.11
                            rust-winapi-x86-64-pc-windows-gnu-0.4.0
                            rust-windows-0.48.0
                            rust-windows-0.59.0
                            rust-windows-0.61.3
                            rust-windows-0.62.2
                            rust-windows-collections-0.2.0
                            rust-windows-collections-0.3.2
                            rust-windows-core-0.59.0
                            rust-windows-core-0.61.2
                            rust-windows-core-0.62.2
                            rust-windows-future-0.2.1
                            rust-windows-future-0.3.2
                            rust-windows-implement-0.59.0
                            rust-windows-implement-0.60.2
                            rust-windows-interface-0.59.3
                            rust-windows-link-0.1.3
                            rust-windows-link-0.2.1
                            rust-windows-numerics-0.2.0
                            rust-windows-numerics-0.3.1
                            rust-windows-registry-0.5.3
                            rust-windows-registry-0.6.1
                            rust-windows-result-0.3.4
                            rust-windows-result-0.4.1
                            rust-windows-strings-0.3.1
                            rust-windows-strings-0.4.2
                            rust-windows-strings-0.5.1
                            rust-windows-sys-0.45.0
                            rust-windows-sys-0.52.0
                            rust-windows-sys-0.59.0
                            rust-windows-sys-0.60.2
                            rust-windows-sys-0.61.2
                            rust-windows-targets-0.42.2
                            rust-windows-targets-0.48.5
                            rust-windows-targets-0.52.6
                            rust-windows-targets-0.53.5
                            rust-windows-threading-0.1.0
                            rust-windows-threading-0.2.1
                            rust-windows-aarch64-gnullvm-0.42.2
                            rust-windows-aarch64-gnullvm-0.48.5
                            rust-windows-aarch64-gnullvm-0.52.6
                            rust-windows-aarch64-gnullvm-0.53.1
                            rust-windows-aarch64-msvc-0.42.2
                            rust-windows-aarch64-msvc-0.48.5
                            rust-windows-aarch64-msvc-0.52.6
                            rust-windows-aarch64-msvc-0.53.1
                            rust-windows-i686-gnu-0.42.2
                            rust-windows-i686-gnu-0.48.5
                            rust-windows-i686-gnu-0.52.6
                            rust-windows-i686-gnu-0.53.1
                            rust-windows-i686-gnullvm-0.52.6
                            rust-windows-i686-gnullvm-0.53.1
                            rust-windows-i686-msvc-0.42.2
                            rust-windows-i686-msvc-0.48.5
                            rust-windows-i686-msvc-0.52.6
                            rust-windows-i686-msvc-0.53.1
                            rust-windows-x86-64-gnu-0.42.2
                            rust-windows-x86-64-gnu-0.48.5
                            rust-windows-x86-64-gnu-0.52.6
                            rust-windows-x86-64-gnu-0.53.1
                            rust-windows-x86-64-gnullvm-0.42.2
                            rust-windows-x86-64-gnullvm-0.48.5
                            rust-windows-x86-64-gnullvm-0.52.6
                            rust-windows-x86-64-gnullvm-0.53.1
                            rust-windows-x86-64-msvc-0.42.2
                            rust-windows-x86-64-msvc-0.48.5
                            rust-windows-x86-64-msvc-0.52.6
                            rust-windows-x86-64-msvc-0.53.1
                            rust-winnow-0.7.14
                            rust-winsafe-0.0.19
                            rust-winver-1.0.0
                            rust-wit-bindgen-0.51.0
                            rust-wit-bindgen-core-0.51.0
                            rust-wit-bindgen-rust-0.51.0
                            rust-wit-bindgen-rust-macro-0.51.0
                            rust-wit-component-0.244.0
                            rust-wit-parser-0.244.0
                            rust-wmi-0.16.0
                            rust-writeable-0.6.2
                            rust-wyz-0.5.1
                            rust-x509-cert-0.2.5
                            rust-x509-tsp-0.1.0
                            rust-xattr-1.6.1
                            rust-xdg-home-1.3.0
                            rust-xmlparser-0.13.6
                            rust-xxhash-rust-0.8.15
                            rust-xz2-0.1.7
                            rust-yaml-rust-0.4.5
                            rust-yaml-rust2-0.10.4
                            rust-yoke-0.8.1
                            rust-yoke-derive-0.8.1
                            rust-zbus-4.4.0
                            rust-zbus-5.13.2
                            rust-zbus-macros-4.4.0
                            rust-zbus-macros-5.13.2
                            rust-zbus-names-3.0.0
                            rust-zbus-names-4.3.1
                            rust-zerocopy-0.8.39
                            rust-zerocopy-derive-0.8.39
                            rust-zerofrom-0.1.6
                            rust-zerofrom-derive-0.1.6
                            rust-zeroize-1.8.2
                            rust-zeroize-derive-1.4.3
                            rust-zerotrie-0.2.3
                            rust-zerovec-0.11.5
                            rust-zerovec-derive-0.11.2
                            rust-zip-2.4.2
                            rust-zip-6.0.0
                            rust-zlib-rs-0.6.2
                            rust-zmij-1.0.21
                            rust-zopfli-0.8.3
                            rust-zstd-0.13.3
                            rust-zstd-safe-7.2.4
                            rust-zstd-sys-2.0.16+zstd.1.5.7
                            rust-zvariant-4.2.0
                            rust-zvariant-5.9.2
                            rust-zvariant-derive-4.2.0
                            rust-zvariant-derive-5.9.2
                            rust-zvariant-utils-2.1.0
                            rust-zvariant-utils-3.3.0))
                     (resvg =>
                            (list rust-adler2-2.0.1
                                  rust-arrayref-0.3.9
                                  rust-arrayvec-0.7.6
                                  rust-autocfg-0.1.8
                                  rust-autocfg-1.5.0
                                  rust-base64-0.22.1
                                  rust-bitflags-1.3.2
                                  rust-bitflags-2.10.0
                                  rust-bytemuck-1.24.0
                                  rust-byteorder-lite-0.1.0
                                  rust-cfg-if-1.0.4
                                  rust-cloudabi-0.0.3
                                  rust-color-quant-1.1.0
                                  rust-core-maths-0.1.1
                                  rust-crc32fast-1.5.0
                                  rust-data-url-0.3.2
                                  rust-either-1.15.0
                                  rust-euclid-0.22.11
                                  rust-fdeflate-0.3.7
                                  rust-flate2-1.1.5
                                  rust-float-cmp-0.9.0
                                  rust-fontconfig-parser-0.5.8
                                  rust-fontdb-0.23.0
                                  rust-fuchsia-cprng-0.1.1
                                  rust-gif-0.14.1
                                  rust-image-webp-0.2.4
                                  rust-imagesize-0.14.0
                                  rust-itertools-0.14.0
                                  rust-kurbo-0.13.0
                                  rust-libc-0.2.180
                                  rust-libm-0.2.15
                                  rust-log-0.4.29
                                  rust-memchr-2.7.6
                                  rust-memmap2-0.9.9
                                  rust-miniz-oxide-0.8.9
                                  rust-num-traits-0.2.19
                                  rust-once-cell-1.21.3
                                  rust-phf-codegen-0.7.24
                                  rust-phf-generator-0.7.24
                                  rust-phf-shared-0.7.24
                                  rust-pico-args-0.5.0
                                  rust-png-0.18.0
                                  rust-quick-error-2.0.1
                                  rust-rand-0.6.5
                                  rust-rand-chacha-0.1.1
                                  rust-rand-core-0.3.1
                                  rust-rand-core-0.4.2
                                  rust-rand-hc-0.1.0
                                  rust-rand-isaac-0.1.1
                                  rust-rand-jitter-0.1.4
                                  rust-rand-os-0.1.3
                                  rust-rand-pcg-0.1.2
                                  rust-rand-xorshift-0.1.1
                                  rust-rdrand-0.4.0
                                  rust-rgb-0.8.52
                                  rust-roxmltree-0.20.0
                                  rust-roxmltree-0.21.1
                                  rust-rustybuzz-0.20.1
                                  rust-simd-adler32-0.3.8
                                  rust-simplecss-0.2.2
                                  rust-siphasher-0.2.3
                                  rust-siphasher-1.0.1
                                  rust-slotmap-1.1.1
                                  rust-smallvec-1.15.1
                                  rust-strict-num-0.1.1
                                  rust-svgtypes-0.16.1
                                  rust-tiny-skia-0.12.0
                                  rust-tiny-skia-path-0.12.0
                                  rust-tinyvec-1.10.0
                                  rust-tinyvec-macros-0.1.1
                                  rust-ttf-parser-0.25.1
                                  rust-unicode-bidi-0.3.18
                                  rust-unicode-bidi-mirroring-0.4.0
                                  rust-unicode-ccc-0.4.0
                                  rust-unicode-properties-0.1.4
                                  rust-unicode-script-0.5.8
                                  rust-unicode-vo-0.1.0
                                  rust-version-check-0.9.5
                                  rust-weezl-0.1.12
                                  rust-winapi-0.3.9
                                  rust-winapi-i686-pc-windows-gnu-0.4.0
                                  rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                  rust-xmlwriter-0.1.0
                                  rust-zune-core-0.5.0
                                  rust-zune-jpeg-0.5.8))
                     (rmpc =>
                           (list rust-adler2-2.0.1
                                 rust-aho-corasick-1.1.4
                                 rust-aligned-0.4.3
                                 rust-aligned-vec-0.6.4
                                 rust-allocator-api2-0.2.21
                                 rust-android-system-properties-0.1.5
                                 rust-ansi-colours-1.2.3
                                 rust-anstream-0.6.21
                                 rust-anstyle-1.0.13
                                 rust-anstyle-parse-0.2.7
                                 rust-anstyle-query-1.1.5
                                 rust-anstyle-wincon-3.0.7
                                 rust-anyhow-1.0.100
                                 rust-arbitrary-1.4.1
                                 rust-arg-enum-proc-macro-0.3.4
                                 rust-arrayvec-0.7.6
                                 rust-as-slice-0.2.1
                                 rust-async-broadcast-0.7.2
                                 rust-async-channel-2.5.0
                                 rust-async-executor-1.14.0
                                 rust-async-io-2.6.0
                                 rust-async-lock-3.4.2
                                 rust-async-process-2.5.0
                                 rust-async-recursion-1.1.1
                                 rust-async-signal-0.2.13
                                 rust-async-task-4.7.1
                                 rust-async-trait-0.1.89
                                 rust-atomic-0.6.1
                                 rust-atomic-waker-1.1.2
                                 rust-autocfg-1.5.0
                                 rust-av-scenechange-0.14.1
                                 rust-av1-grain-0.2.5
                                 rust-avif-serialize-0.8.6
                                 rust-aws-lc-rs-1.16.1
                                 rust-aws-lc-sys-0.38.0
                                 rust-base64-0.22.1
                                 rust-bit-set-0.5.3
                                 rust-bit-vec-0.6.3
                                 rust-bit-field-0.10.3
                                 rust-bitflags-1.3.2
                                 rust-bitflags-2.10.0
                                 rust-bitstream-io-4.9.0
                                 rust-block-buffer-0.10.4
                                 rust-blocking-1.6.2
                                 rust-bon-3.8.2
                                 rust-bon-macros-3.8.2
                                 rust-bstr-1.12.1
                                 rust-built-0.8.0
                                 rust-bumpalo-3.19.0
                                 rust-bytemuck-1.24.0
                                 rust-byteorder-lite-0.1.0
                                 rust-bytes-1.11.1
                                 rust-castaway-0.2.4
                                 rust-cc-1.2.48
                                 rust-cesu8-1.1.0
                                 rust-cfg-if-1.0.4
                                 rust-cfg-aliases-0.2.1
                                 rust-chrono-0.4.43
                                 rust-clap-4.5.56
                                 rust-clap-builder-4.5.56
                                 rust-clap-complete-4.5.65
                                 rust-clap-derive-4.5.55
                                 rust-clap-lex-0.7.6
                                 rust-clap-mangen-0.2.31
                                 rust-cmake-0.1.57
                                 rust-color-quant-1.1.0
                                 rust-colorchoice-1.0.4
                                 rust-combine-4.6.7
                                 rust-compact-str-0.9.0
                                 rust-concurrent-queue-2.5.0
                                 rust-console-0.16.1
                                 rust-convert-case-0.10.0
                                 rust-core-foundation-0.9.4
                                 rust-core-foundation-0.10.1
                                 rust-core-foundation-sys-0.8.7
                                 rust-core2-0.4.0
                                 rust-cpufeatures-0.2.17
                                 rust-crc32fast-1.5.0
                                 rust-crossbeam-0.8.4
                                 rust-crossbeam-channel-0.5.15
                                 rust-crossbeam-deque-0.8.6
                                 rust-crossbeam-epoch-0.9.18
                                 rust-crossbeam-queue-0.3.12
                                 rust-crossbeam-utils-0.8.21
                                 rust-crossterm-0.29.0
                                 rust-crossterm-winapi-0.9.1
                                 rust-crunchy-0.2.3
                                 rust-crypto-common-0.1.7
                                 rust-csscolorparser-0.6.2
                                 rust-darling-0.20.11
                                 rust-darling-0.21.3
                                 rust-darling-core-0.20.11
                                 rust-darling-core-0.21.3
                                 rust-darling-macro-0.20.11
                                 rust-darling-macro-0.21.3
                                 rust-deltae-0.3.2
                                 rust-deranged-0.5.5
                                 rust-derive-builder-0.20.2
                                 rust-derive-builder-core-0.20.2
                                 rust-derive-builder-macro-0.20.2
                                 rust-derive-more-2.1.1
                                 rust-derive-more-impl-2.1.1
                                 rust-dialoguer-0.12.0
                                 rust-digest-0.10.7
                                 rust-displaydoc-0.2.5
                                 rust-document-features-0.2.12
                                 rust-dunce-1.0.5
                                 rust-dyn-clone-1.0.19
                                 rust-either-1.15.0
                                 rust-encode-unicode-1.0.0
                                 rust-encoding-rs-0.8.35
                                 rust-endi-1.1.1
                                 rust-enum-map-2.7.3
                                 rust-enum-map-derive-0.17.0
                                 rust-enumflags2-0.7.12
                                 rust-enumflags2-derive-0.7.12
                                 rust-env-home-0.1.0
                                 rust-equator-0.4.2
                                 rust-equator-macro-0.4.2
                                 rust-equivalent-1.0.2
                                 rust-erased-serde-0.4.9
                                 rust-errno-0.3.14
                                 rust-euclid-0.22.11
                                 rust-event-listener-5.4.1
                                 rust-event-listener-strategy-0.5.4
                                 rust-exr-1.74.0
                                 rust-fancy-regex-0.11.0
                                 rust-fastrand-2.3.0
                                 rust-fax-0.2.6
                                 rust-fax-derive-0.2.0
                                 rust-fdeflate-0.3.7
                                 rust-file-id-0.2.3
                                 rust-filedescriptor-0.8.3
                                 rust-find-msvc-tools-0.1.5
                                 rust-finl-unicode-1.4.0
                                 rust-fixedbitset-0.4.2
                                 rust-flate2-1.1.8
                                 rust-flexi-logger-0.31.8
                                 rust-fnv-1.0.7
                                 rust-foldhash-0.2.0
                                 rust-form-urlencoded-1.2.2
                                 rust-fs-extra-1.3.0
                                 rust-fsevent-sys-4.1.0
                                 rust-futures-channel-0.3.31
                                 rust-futures-core-0.3.31
                                 rust-futures-io-0.3.32
                                 rust-futures-lite-2.6.1
                                 rust-futures-macro-0.3.31
                                 rust-futures-sink-0.3.32
                                 rust-futures-task-0.3.31
                                 rust-futures-timer-3.0.3
                                 rust-futures-util-0.3.31
                                 rust-generic-array-0.14.7
                                 rust-getrandom-0.2.17
                                 rust-getrandom-0.3.4
                                 rust-gif-0.14.1
                                 rust-glob-0.3.2
                                 rust-h2-0.4.13
                                 rust-half-2.7.1
                                 rust-hashbrown-0.12.3
                                 rust-hashbrown-0.16.1
                                 rust-heck-0.5.0
                                 rust-hermit-abi-0.5.2
                                 rust-hex-0.4.3
                                 rust-http-1.4.0
                                 rust-http-body-1.0.1
                                 rust-http-body-util-0.1.3
                                 rust-httparse-1.10.1
                                 rust-hyper-1.8.1
                                 rust-hyper-rustls-0.27.7
                                 rust-hyper-util-0.1.20
                                 rust-iana-time-zone-0.1.64
                                 rust-iana-time-zone-haiku-0.1.2
                                 rust-icu-collections-2.0.0
                                 rust-icu-locale-core-2.0.0
                                 rust-icu-normalizer-2.0.0
                                 rust-icu-normalizer-data-2.0.0
                                 rust-icu-properties-2.0.1
                                 rust-icu-properties-data-2.0.1
                                 rust-icu-provider-2.0.0
                                 rust-ident-case-1.0.1
                                 rust-idna-1.1.0
                                 rust-idna-adapter-1.2.1
                                 rust-image-0.25.9
                                 rust-image-webp-0.2.4
                                 rust-imgref-1.12.0
                                 rust-indexmap-1.9.3
                                 rust-indexmap-2.12.1
                                 rust-indoc-2.0.7
                                 rust-inotify-0.11.0
                                 rust-inotify-sys-0.1.5
                                 rust-instability-0.3.10
                                 rust-interpolate-name-0.2.4
                                 rust-ipnet-2.12.0
                                 rust-iri-string-0.7.10
                                 rust-is-terminal-polyfill-1.70.2
                                 rust-itertools-0.13.0
                                 rust-itertools-0.14.0
                                 rust-itoa-1.0.15
                                 rust-jni-0.21.1
                                 rust-jni-sys-0.3.0
                                 rust-jobserver-0.1.34
                                 rust-js-sys-0.3.77
                                 rust-kasuari-0.4.11
                                 rust-kqueue-1.1.1
                                 rust-kqueue-sys-1.0.4
                                 rust-lab-0.11.0
                                 rust-lazy-static-1.5.0
                                 rust-lebe-0.5.3
                                 rust-libc-0.2.178
                                 rust-libfuzzer-sys-0.4.9
                                 rust-line-clipping-0.3.5
                                 rust-linux-raw-sys-0.11.0
                                 rust-litemap-0.8.0
                                 rust-litrs-1.0.0
                                 rust-lock-api-0.4.14
                                 rust-log-0.4.29
                                 rust-loop9-0.1.5
                                 rust-lru-0.16.2
                                 rust-lru-slab-0.1.2
                                 rust-lua-src-550.0.0
                                 rust-luajit-src-210.6.6+707c12b
                                 rust-mac-address-1.1.8
                                 rust-matchers-0.2.0
                                 rust-maybe-rayon-0.1.1
                                 rust-memchr-2.7.6
                                 rust-memmem-0.1.1
                                 rust-memoffset-0.9.1
                                 rust-mime-0.3.17
                                 rust-minimal-lexical-0.2.1
                                 rust-miniz-oxide-0.8.9
                                 rust-mio-1.1.1
                                 rust-mlua-0.11.6
                                 rust-mlua-sys-0.10.0
                                 rust-moxcms-0.7.11
                                 rust-new-debug-unreachable-1.0.6
                                 rust-nix-0.29.0
                                 rust-nom-7.1.3
                                 rust-nom-8.0.0
                                 rust-noop-proc-macro-0.3.0
                                 rust-notify-8.2.0
                                 rust-notify-debouncer-full-0.7.0
                                 rust-notify-types-2.0.0
                                 rust-ntapi-0.4.1
                                 rust-nu-ansi-term-0.50.3
                                 rust-num-bigint-0.4.6
                                 rust-num-conv-0.2.0
                                 rust-num-derive-0.4.2
                                 rust-num-integer-0.1.46
                                 rust-num-rational-0.4.2
                                 rust-num-traits-0.2.19
                                 rust-num-threads-0.1.7
                                 rust-objc2-core-foundation-0.3.2
                                 rust-objc2-io-kit-0.3.2
                                 rust-once-cell-1.21.3
                                 rust-openssl-probe-0.2.1
                                 rust-ordered-float-2.10.1
                                 rust-ordered-float-4.6.0
                                 rust-ordered-stream-0.2.0
                                 rust-parking-2.2.1
                                 rust-parking-lot-0.12.5
                                 rust-parking-lot-core-0.9.12
                                 rust-paste-1.0.15
                                 rust-pastey-0.1.1
                                 rust-percent-encoding-2.3.2
                                 rust-pest-2.8.4
                                 rust-pest-derive-2.8.4
                                 rust-pest-generator-2.8.4
                                 rust-pest-meta-2.8.4
                                 rust-phf-0.11.3
                                 rust-phf-codegen-0.11.3
                                 rust-phf-generator-0.11.3
                                 rust-phf-macros-0.11.3
                                 rust-phf-shared-0.11.3
                                 rust-pin-project-lite-0.2.16
                                 rust-pin-utils-0.1.0
                                 rust-piper-0.2.5
                                 rust-pkg-config-0.3.32
                                 rust-png-0.18.0
                                 rust-polling-3.11.0
                                 rust-portable-atomic-1.12.0
                                 rust-potential-utf-0.1.2
                                 rust-powerfmt-0.2.0
                                 rust-ppv-lite86-0.2.21
                                 rust-prettyplease-0.2.37
                                 rust-proc-macro-crate-3.3.0
                                 rust-proc-macro2-1.0.103
                                 rust-profiling-1.0.17
                                 rust-profiling-procmacros-1.0.17
                                 rust-pxfm-0.1.27
                                 rust-qoi-0.4.1
                                 rust-quick-error-2.0.1
                                 rust-quinn-0.11.9
                                 rust-quinn-proto-0.11.13
                                 rust-quinn-udp-0.5.14
                                 rust-quote-1.0.42
                                 rust-r-efi-5.2.0
                                 rust-rand-0.8.5
                                 rust-rand-0.9.2
                                 rust-rand-chacha-0.9.0
                                 rust-rand-core-0.6.4
                                 rust-rand-core-0.9.3
                                 rust-ratatui-0.30.0
                                 rust-ratatui-core-0.1.0
                                 rust-ratatui-crossterm-0.1.0
                                 rust-ratatui-macros-0.7.0
                                 rust-ratatui-termwiz-0.1.0
                                 rust-ratatui-widgets-0.3.0
                                 rust-rav1e-0.8.1
                                 rust-ravif-0.12.0
                                 rust-rayon-1.11.0
                                 rust-rayon-core-1.13.0
                                 rust-redox-syscall-0.5.11
                                 rust-ref-cast-1.0.25
                                 rust-ref-cast-impl-1.0.25
                                 rust-regex-1.12.2
                                 rust-regex-automata-0.4.13
                                 rust-regex-syntax-0.8.8
                                 rust-relative-path-1.9.3
                                 rust-reqwest-0.13.2
                                 rust-rgb-0.8.52
                                 rust-ring-0.17.14
                                 rust-roff-0.2.2
                                 rust-ron-0.12.0
                                 rust-rstest-0.26.1
                                 rust-rstest-macros-0.26.1
                                 rust-rustc-hash-2.1.1
                                 rust-rustc-version-0.4.1
                                 rust-rustix-1.1.3
                                 rust-rustls-0.23.37
                                 rust-rustls-native-certs-0.8.3
                                 rust-rustls-pki-types-1.14.0
                                 rust-rustls-platform-verifier-0.6.2
                                 rust-rustls-platform-verifier-android-0.1.1
                                 rust-rustls-webpki-0.103.9
                                 rust-rustversion-1.0.22
                                 rust-ryu-1.0.20
                                 rust-same-file-1.0.6
                                 rust-schannel-0.1.28
                                 rust-schemars-0.9.0
                                 rust-schemars-1.1.0
                                 rust-scopeguard-1.2.0
                                 rust-security-framework-3.6.0
                                 rust-security-framework-sys-2.17.0
                                 rust-semver-1.0.27
                                 rust-serde-1.0.228
                                 rust-serde-value-0.7.0
                                 rust-serde-core-1.0.228
                                 rust-serde-derive-1.0.228
                                 rust-serde-json-1.0.149
                                 rust-serde-path-to-error-0.1.20
                                 rust-serde-repr-0.1.20
                                 rust-serde-with-3.16.1
                                 rust-serde-with-macros-3.16.1
                                 rust-sha2-0.10.9
                                 rust-sharded-slab-0.1.7
                                 rust-shell-words-1.1.0
                                 rust-shlex-1.3.0
                                 rust-signal-hook-0.3.18
                                 rust-signal-hook-mio-0.2.5
                                 rust-signal-hook-registry-1.4.7
                                 rust-simd-adler32-0.3.7
                                 rust-simd-helpers-0.1.0
                                 rust-siphasher-1.0.1
                                 rust-slab-0.4.11
                                 rust-smallvec-1.15.1
                                 rust-smawk-0.3.2
                                 rust-socket2-0.6.2
                                 rust-stable-deref-trait-1.2.1
                                 rust-static-assertions-1.1.0
                                 rust-strsim-0.11.1
                                 rust-strum-0.27.2
                                 rust-strum-macros-0.27.1
                                 rust-subtle-2.6.1
                                 rust-syn-1.0.109
                                 rust-syn-2.0.111
                                 rust-sync-wrapper-1.0.2
                                 rust-synstructure-0.13.2
                                 rust-sysinfo-0.38.0
                                 rust-system-configuration-0.7.0
                                 rust-system-configuration-sys-0.6.0
                                 rust-tempfile-3.25.0
                                 rust-terminfo-0.9.0
                                 rust-termios-0.3.3
                                 rust-termwiz-0.23.3
                                 rust-test-case-3.3.1
                                 rust-test-case-core-3.3.1
                                 rust-test-case-macros-3.3.1
                                 rust-textwrap-0.16.2
                                 rust-thiserror-1.0.69
                                 rust-thiserror-2.0.18
                                 rust-thiserror-impl-1.0.69
                                 rust-thiserror-impl-2.0.18
                                 rust-thread-local-1.1.9
                                 rust-tiff-0.10.3
                                 rust-time-0.3.46
                                 rust-time-core-0.1.8
                                 rust-time-macros-0.2.26
                                 rust-tinystr-0.8.1
                                 rust-tinyvec-1.10.0
                                 rust-tinyvec-macros-0.1.1
                                 rust-tokio-1.49.0
                                 rust-tokio-macros-2.6.0
                                 rust-tokio-rustls-0.26.4
                                 rust-tokio-util-0.7.18
                                 rust-toml-datetime-0.6.11
                                 rust-toml-edit-0.22.27
                                 rust-tower-0.5.3
                                 rust-tower-http-0.6.8
                                 rust-tower-layer-0.3.3
                                 rust-tower-service-0.3.3
                                 rust-tracing-0.1.44
                                 rust-tracing-attributes-0.1.31
                                 rust-tracing-core-0.1.36
                                 rust-tracing-log-0.2.0
                                 rust-tracing-subscriber-0.3.22
                                 rust-try-lock-0.2.5
                                 rust-typeid-1.0.3
                                 rust-typenum-1.19.0
                                 rust-ucd-trie-0.1.7
                                 rust-uds-windows-1.1.0
                                 rust-unicase-2.9.0
                                 rust-unicode-ident-1.0.22
                                 rust-unicode-linebreak-0.1.5
                                 rust-unicode-segmentation-1.12.0
                                 rust-unicode-truncate-2.0.0
                                 rust-unicode-width-0.2.0
                                 rust-unicode-xid-0.2.6
                                 rust-untrusted-0.9.0
                                 rust-url-2.5.8
                                 rust-utf8-iter-1.0.4
                                 rust-utf8parse-0.2.2
                                 rust-uuid-1.19.0
                                 rust-v-frame-0.3.9
                                 rust-valuable-0.1.1
                                 rust-vergen-9.1.0
                                 rust-vergen-gitcl-9.1.0
                                 rust-vergen-lib-9.1.0
                                 rust-version-check-0.9.5
                                 rust-vtparse-0.6.2
                                 rust-walkdir-2.5.0
                                 rust-want-0.3.1
                                 rust-wasi-0.11.0+wasi-snapshot-preview1
                                 rust-wasip2-1.0.1+wasi-0.2.4
                                 rust-wasm-bindgen-0.2.100
                                 rust-wasm-bindgen-backend-0.2.100
                                 rust-wasm-bindgen-futures-0.4.50
                                 rust-wasm-bindgen-macro-0.2.100
                                 rust-wasm-bindgen-macro-support-0.2.100
                                 rust-wasm-bindgen-shared-0.2.100
                                 rust-web-sys-0.3.77
                                 rust-web-time-1.1.0
                                 rust-webpki-root-certs-1.0.6
                                 rust-weezl-0.1.12
                                 rust-wezterm-bidi-0.2.3
                                 rust-wezterm-blob-leases-0.1.1
                                 rust-wezterm-color-types-0.3.0
                                 rust-wezterm-dynamic-0.2.1
                                 rust-wezterm-dynamic-derive-0.1.1
                                 rust-wezterm-input-types-0.1.0
                                 rust-which-8.0.0
                                 rust-winapi-0.3.9
                                 rust-winapi-i686-pc-windows-gnu-0.4.0
                                 rust-winapi-util-0.1.9
                                 rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                 rust-windows-0.62.1
                                 rust-windows-collections-0.3.1
                                 rust-windows-core-0.62.1
                                 rust-windows-future-0.3.1
                                 rust-windows-implement-0.60.2
                                 rust-windows-interface-0.59.3
                                 rust-windows-link-0.2.0
                                 rust-windows-numerics-0.3.0
                                 rust-windows-registry-0.6.0
                                 rust-windows-result-0.4.0
                                 rust-windows-strings-0.5.0
                                 rust-windows-sys-0.45.0
                                 rust-windows-sys-0.52.0
                                 rust-windows-sys-0.59.0
                                 rust-windows-sys-0.60.2
                                 rust-windows-sys-0.61.0
                                 rust-windows-targets-0.42.2
                                 rust-windows-targets-0.52.6
                                 rust-windows-targets-0.53.4
                                 rust-windows-threading-0.2.0
                                 rust-windows-aarch64-gnullvm-0.42.2
                                 rust-windows-aarch64-gnullvm-0.52.6
                                 rust-windows-aarch64-gnullvm-0.53.1
                                 rust-windows-aarch64-msvc-0.42.2
                                 rust-windows-aarch64-msvc-0.52.6
                                 rust-windows-aarch64-msvc-0.53.1
                                 rust-windows-i686-gnu-0.42.2
                                 rust-windows-i686-gnu-0.52.6
                                 rust-windows-i686-gnu-0.53.1
                                 rust-windows-i686-gnullvm-0.52.6
                                 rust-windows-i686-gnullvm-0.53.1
                                 rust-windows-i686-msvc-0.42.2
                                 rust-windows-i686-msvc-0.52.6
                                 rust-windows-i686-msvc-0.53.1
                                 rust-windows-x86-64-gnu-0.42.2
                                 rust-windows-x86-64-gnu-0.52.6
                                 rust-windows-x86-64-gnu-0.53.1
                                 rust-windows-x86-64-gnullvm-0.42.2
                                 rust-windows-x86-64-gnullvm-0.52.6
                                 rust-windows-x86-64-gnullvm-0.53.1
                                 rust-windows-x86-64-msvc-0.42.2
                                 rust-windows-x86-64-msvc-0.52.6
                                 rust-windows-x86-64-msvc-0.53.1
                                 rust-winnow-0.7.14
                                 rust-winsafe-0.0.19
                                 rust-wit-bindgen-0.46.0
                                 rust-writeable-0.6.1
                                 rust-y4m-0.8.0
                                 rust-yoke-0.8.0
                                 rust-yoke-derive-0.8.0
                                 rust-zbus-5.14.0
                                 rust-zbus-macros-5.14.0
                                 rust-zbus-names-4.3.1
                                 rust-zerocopy-0.8.31
                                 rust-zerocopy-derive-0.8.31
                                 rust-zerofrom-0.1.6
                                 rust-zerofrom-derive-0.1.6
                                 rust-zeroize-1.8.2
                                 rust-zerotrie-0.2.2
                                 rust-zerovec-0.11.2
                                 rust-zerovec-derive-0.11.1
                                 rust-zmij-1.0.18
                                 rust-zune-core-0.4.12
                                 rust-zune-core-0.5.0
                                 rust-zune-inflate-0.2.54
                                 rust-zune-jpeg-0.4.21
                                 rust-zune-jpeg-0.5.7
                                 rust-zvariant-5.10.0
                                 rust-zvariant-derive-5.10.0
                                 rust-zvariant-utils-3.3.0))
                     (rust-pubgrub-for-pixi =>
                                            (list rust-aho-corasick-1.1.3
                                             rust-anes-0.1.6
                                             rust-anstream-0.6.18
                                             rust-anstyle-1.0.10
                                             rust-anstyle-parse-0.2.6
                                             rust-anstyle-query-1.1.2
                                             rust-anstyle-wincon-3.0.7
                                             rust-anyhow-1.0.95
                                             rust-autocfg-1.4.0
                                             rust-base64-0.22.1
                                             rust-bit-set-0.8.0
                                             rust-bit-vec-0.8.0
                                             rust-bitflags-2.8.0
                                             rust-bumpalo-3.16.0
                                             rust-byteorder-1.5.0
                                             rust-cast-0.3.0
                                             rust-cfg-if-1.0.0
                                             rust-ciborium-0.2.2
                                             rust-ciborium-io-0.2.2
                                             rust-ciborium-ll-0.2.2
                                             rust-clap-4.5.27
                                             rust-clap-builder-4.5.27
                                             rust-clap-lex-0.7.4
                                             rust-codspeed-2.7.2
                                             rust-codspeed-criterion-compat-2.7.2
                                             rust-colorchoice-1.0.3
                                             rust-colored-2.2.0
                                             rust-criterion-0.5.1
                                             rust-criterion-plot-0.5.0
                                             rust-crossbeam-deque-0.8.6
                                             rust-crossbeam-epoch-0.9.18
                                             rust-crossbeam-utils-0.8.21
                                             rust-crunchy-0.2.3
                                             rust-either-1.13.0
                                             rust-env-filter-0.1.3
                                             rust-env-logger-0.11.6
                                             rust-equivalent-1.0.1
                                             rust-errno-0.3.10
                                             rust-fastrand-2.3.0
                                             rust-fnv-1.0.7
                                             rust-getrandom-0.2.15
                                             rust-half-2.4.1
                                             rust-hashbrown-0.15.2
                                             rust-hermit-abi-0.4.0
                                             rust-humantime-2.1.0
                                             rust-indexmap-2.7.1
                                             rust-is-terminal-0.4.15
                                             rust-is-terminal-polyfill-1.70.1
                                             rust-itertools-0.10.5
                                             rust-itoa-0.4.8
                                             rust-itoa-1.0.14
                                             rust-js-sys-0.3.77
                                             rust-lazy-static-1.5.0
                                             rust-leb128-0.2.5
                                             rust-libc-0.2.169
                                             rust-linux-raw-sys-0.4.15
                                             rust-log-0.4.27
                                             rust-memchr-2.7.4
                                             rust-num-traits-0.2.19
                                             rust-once-cell-1.20.2
                                             rust-oorandom-11.1.4
                                             rust-ordered-float-2.10.1
                                             rust-partial-ref-0.3.3
                                             rust-partial-ref-derive-0.3.3
                                             rust-plotters-0.3.7
                                             rust-plotters-backend-0.3.7
                                             rust-plotters-svg-0.3.7
                                             rust-ppv-lite86-0.2.20
                                             rust-priority-queue-2.3.1
                                             rust-proc-macro2-1.0.93
                                             rust-proptest-1.6.0
                                             rust-quick-error-1.2.3
                                             rust-quote-1.0.38
                                             rust-rand-0.8.5
                                             rust-rand-chacha-0.3.1
                                             rust-rand-core-0.6.4
                                             rust-rand-xorshift-0.3.0
                                             rust-rayon-1.10.0
                                             rust-rayon-core-1.12.1
                                             rust-regex-1.11.1
                                             rust-regex-automata-0.4.9
                                             rust-regex-syntax-0.8.5
                                             rust-ron-0.10.1
                                             rust-rustc-hash-1.1.0
                                             rust-rustc-hash-2.1.1
                                             rust-rustix-0.38.44
                                             rust-rustversion-1.0.19
                                             rust-rusty-fork-0.3.0
                                             rust-ryu-1.0.18
                                             rust-same-file-1.0.6
                                             rust-serde-1.0.219
                                             rust-serde-derive-1.0.219
                                             rust-serde-json-1.0.137
                                             rust-smallvec-1.14.0
                                             rust-syn-1.0.109
                                             rust-syn-2.0.96
                                             rust-synstructure-0.12.6
                                             rust-tempfile-3.15.0
                                             rust-thiserror-1.0.69
                                             rust-thiserror-2.0.12
                                             rust-thiserror-impl-1.0.69
                                             rust-thiserror-impl-2.0.12
                                             rust-tinytemplate-1.2.1
                                             rust-unarray-0.1.4
                                             rust-unicode-ident-1.0.14
                                             rust-unicode-xid-0.2.6
                                             rust-utf8parse-0.2.2
                                             rust-varisat-0.2.2
                                             rust-varisat-checker-0.2.2
                                             rust-varisat-dimacs-0.2.2
                                             rust-varisat-formula-0.2.2
                                             rust-varisat-internal-macros-0.2.2
                                             rust-varisat-internal-proof-0.2.2
                                             rust-vec-mut-scan-0.3.0
                                             rust-wait-timeout-0.2.0
                                             rust-walkdir-2.5.0
                                             rust-wasi-0.11.0+wasi-snapshot-preview1
                                             rust-wasm-bindgen-0.2.100
                                             rust-wasm-bindgen-backend-0.2.100
                                             rust-wasm-bindgen-macro-0.2.100
                                             rust-wasm-bindgen-macro-support-0.2.100
                                             rust-wasm-bindgen-shared-0.2.100
                                             rust-web-sys-0.3.77
                                             rust-winapi-util-0.1.9
                                             rust-windows-sys-0.59.0
                                             rust-windows-targets-0.52.6
                                             rust-windows-aarch64-gnullvm-0.52.6
                                             rust-windows-aarch64-msvc-0.52.6
                                             rust-windows-i686-gnu-0.52.6
                                             rust-windows-i686-gnullvm-0.52.6
                                             rust-windows-i686-msvc-0.52.6
                                             rust-windows-x86-64-gnu-0.52.6
                                             rust-windows-x86-64-gnullvm-0.52.6
                                             rust-windows-x86-64-msvc-0.52.6
                                             rust-zerocopy-0.7.35
                                             rust-zerocopy-derive-0.7.35))
                     (rust-reqwest-middleware-for-pixi =>
                                                       (list
                                                        rust-aho-corasick-1.1.4
                                                        rust-android-system-properties-0.1.5
                                                        rust-anyhow-1.0.102
                                                        rust-assert-json-diff-2.0.2
                                                        rust-async-trait-0.1.89
                                                        rust-atomic-waker-1.1.2
                                                        rust-autocfg-1.5.0
                                                        rust-base64-0.22.1
                                                        rust-bitflags-2.11.0
                                                        rust-bumpalo-3.20.2
                                                        rust-bytes-1.11.1
                                                        rust-cc-1.2.58
                                                        rust-cfg-if-1.0.4
                                                        rust-cfg-aliases-0.2.1
                                                        rust-chrono-0.4.44
                                                        rust-core-foundation-0.9.4
                                                        rust-core-foundation-0.10.1
                                                        rust-core-foundation-sys-0.8.7
                                                        rust-crossbeam-channel-0.5.15
                                                        rust-crossbeam-utils-0.8.21
                                                        rust-deadpool-0.12.3
                                                        rust-deadpool-runtime-0.1.4
                                                        rust-displaydoc-0.2.5
                                                        rust-encoding-rs-0.8.35
                                                        rust-equivalent-1.0.2
                                                        rust-errno-0.3.14
                                                        rust-fastrand-2.3.0
                                                        rust-find-msvc-tools-0.1.9
                                                        rust-fnv-1.0.7
                                                        rust-foldhash-0.1.5
                                                        rust-foreign-types-0.3.2
                                                        rust-foreign-types-shared-0.1.1
                                                        rust-form-urlencoded-1.2.2
                                                        rust-futures-0.3.32
                                                        rust-futures-channel-0.3.32
                                                        rust-futures-core-0.3.32
                                                        rust-futures-executor-0.3.32
                                                        rust-futures-io-0.3.32
                                                        rust-futures-macro-0.3.32
                                                        rust-futures-sink-0.3.32
                                                        rust-futures-task-0.3.32
                                                        rust-futures-util-0.3.32
                                                        rust-getrandom-0.2.17
                                                        rust-getrandom-0.3.4
                                                        rust-getrandom-0.4.2
                                                        rust-glob-0.3.3
                                                        rust-h2-0.4.13
                                                        rust-hashbrown-0.12.3
                                                        rust-hashbrown-0.15.5
                                                        rust-hashbrown-0.16.1
                                                        rust-heck-0.5.0
                                                        rust-hermit-abi-0.5.2
                                                        rust-http-1.4.0
                                                        rust-http-body-1.0.1
                                                        rust-http-body-util-0.1.3
                                                        rust-httparse-1.10.1
                                                        rust-httpdate-1.0.3
                                                        rust-hyper-1.8.1
                                                        rust-hyper-rustls-0.27.7
                                                        rust-hyper-tls-0.6.0
                                                        rust-hyper-util-0.1.20
                                                        rust-iana-time-zone-0.1.65
                                                        rust-iana-time-zone-haiku-0.1.2
                                                        rust-icu-collections-2.1.1
                                                        rust-icu-locale-core-2.1.1
                                                        rust-icu-normalizer-2.1.1
                                                        rust-icu-normalizer-data-2.1.1
                                                        rust-icu-properties-2.1.2
                                                        rust-icu-properties-data-2.1.2
                                                        rust-icu-provider-2.1.1
                                                        rust-id-arena-2.3.0
                                                        rust-idna-1.1.0
                                                        rust-idna-adapter-1.2.1
                                                        rust-indexmap-1.9.3
                                                        rust-indexmap-2.13.0
                                                        rust-ipnet-2.12.0
                                                        rust-iri-string-0.7.11
                                                        rust-itoa-1.0.18
                                                        rust-js-sys-0.3.92
                                                        rust-lazy-static-1.5.0
                                                        rust-leb128fmt-0.1.0
                                                        rust-libc-0.2.183
                                                        rust-linux-raw-sys-0.12.1
                                                        rust-litemap-0.8.1
                                                        rust-lock-api-0.4.14
                                                        rust-log-0.4.29
                                                        rust-lru-slab-0.1.2
                                                        rust-matchit-0.8.6
                                                        rust-memchr-2.8.0
                                                        rust-mime-0.3.17
                                                        rust-mime-guess-2.0.5
                                                        rust-mio-1.2.0
                                                        rust-native-tls-0.2.18
                                                        rust-nu-ansi-term-0.50.3
                                                        rust-num-traits-0.2.19
                                                        rust-num-cpus-1.17.0
                                                        rust-once-cell-1.21.4
                                                        rust-openssl-0.10.76
                                                        rust-openssl-macros-0.1.1
                                                        rust-openssl-probe-0.2.1
                                                        rust-openssl-sys-0.9.112
                                                        rust-opentelemetry-0.20.0
                                                        rust-opentelemetry-0.21.0
                                                        rust-opentelemetry-0.22.0
                                                        rust-opentelemetry-0.23.0
                                                        rust-opentelemetry-0.24.0
                                                        rust-opentelemetry-0.25.0
                                                        rust-opentelemetry-0.26.0
                                                        rust-opentelemetry-0.27.1
                                                        rust-opentelemetry-0.28.0
                                                        rust-opentelemetry-0.29.1
                                                        rust-opentelemetry-0.30.0
                                                        rust-opentelemetry-stdout-0.1.0
                                                        rust-opentelemetry-stdout-0.2.0
                                                        rust-opentelemetry-stdout-0.3.0
                                                        rust-opentelemetry-stdout-0.4.0
                                                        rust-opentelemetry-stdout-0.5.0
                                                        rust-opentelemetry-api-0.20.0
                                                        rust-opentelemetry-sdk-0.20.0
                                                        rust-opentelemetry-sdk-0.21.2
                                                        rust-opentelemetry-sdk-0.22.1
                                                        rust-opentelemetry-sdk-0.23.0
                                                        rust-opentelemetry-sdk-0.24.1
                                                        rust-opentelemetry-sdk-0.25.0
                                                        rust-opentelemetry-sdk-0.26.0
                                                        rust-opentelemetry-sdk-0.27.1
                                                        rust-opentelemetry-sdk-0.28.0
                                                        rust-opentelemetry-sdk-0.29.0
                                                        rust-opentelemetry-sdk-0.30.0
                                                        rust-ordered-float-3.9.2
                                                        rust-ordered-float-4.6.0
                                                        rust-parking-lot-0.12.5
                                                        rust-parking-lot-core-0.9.12
                                                        rust-paste-1.0.15
                                                        rust-percent-encoding-2.3.2
                                                        rust-pin-project-lite-0.2.17
                                                        rust-pin-utils-0.1.0
                                                        rust-pkg-config-0.3.32
                                                        rust-potential-utf-0.1.4
                                                        rust-ppv-lite86-0.2.21
                                                        rust-prettyplease-0.2.37
                                                        rust-proc-macro2-1.0.106
                                                        rust-quinn-0.11.9
                                                        rust-quinn-proto-0.11.14
                                                        rust-quinn-udp-0.5.14
                                                        rust-quote-1.0.45
                                                        rust-r-efi-5.3.0
                                                        rust-r-efi-6.0.0
                                                        rust-rand-0.8.5
                                                        rust-rand-0.9.2
                                                        rust-rand-chacha-0.3.1
                                                        rust-rand-chacha-0.9.0
                                                        rust-rand-core-0.6.4
                                                        rust-rand-core-0.9.5
                                                        rust-redox-syscall-0.5.18
                                                        rust-regex-1.12.3
                                                        rust-regex-automata-0.4.14
                                                        rust-regex-syntax-0.8.10
                                                        rust-reqwest-0.12.28
                                                        rust-retry-policies-0.4.0
                                                        rust-ring-0.17.14
                                                        rust-rustc-hash-2.1.2
                                                        rust-rustix-1.1.4
                                                        rust-rustls-0.23.37
                                                        rust-rustls-pki-types-1.14.0
                                                        rust-rustls-webpki-0.103.10
                                                        rust-rustversion-1.0.22
                                                        rust-ryu-1.0.23
                                                        rust-schannel-0.1.29
                                                        rust-scopeguard-1.2.0
                                                        rust-security-framework-3.7.0
                                                        rust-security-framework-sys-2.17.0
                                                        rust-semver-1.0.27
                                                        rust-serde-1.0.228
                                                        rust-serde-core-1.0.228
                                                        rust-serde-derive-1.0.228
                                                        rust-serde-json-1.0.149
                                                        rust-serde-urlencoded-0.7.1
                                                        rust-sharded-slab-0.1.7
                                                        rust-shlex-1.3.0
                                                        rust-signal-hook-registry-1.4.8
                                                        rust-slab-0.4.12
                                                        rust-smallvec-1.15.1
                                                        rust-socket2-0.6.3
                                                        rust-stable-deref-trait-1.2.1
                                                        rust-subtle-2.6.1
                                                        rust-syn-2.0.117
                                                        rust-sync-wrapper-1.0.2
                                                        rust-synstructure-0.13.2
                                                        rust-system-configuration-0.7.0
                                                        rust-system-configuration-sys-0.6.0
                                                        rust-tempfile-3.27.0
                                                        rust-thiserror-1.0.69
                                                        rust-thiserror-2.0.18
                                                        rust-thiserror-impl-1.0.69
                                                        rust-thiserror-impl-2.0.18
                                                        rust-thread-local-1.1.9
                                                        rust-tinystr-0.8.2
                                                        rust-tinyvec-1.11.0
                                                        rust-tinyvec-macros-0.1.1
                                                        rust-tokio-1.50.0
                                                        rust-tokio-macros-2.6.1
                                                        rust-tokio-native-tls-0.3.1
                                                        rust-tokio-rustls-0.26.4
                                                        rust-tokio-util-0.7.18
                                                        rust-tower-0.5.3
                                                        rust-tower-http-0.6.8
                                                        rust-tower-layer-0.3.3
                                                        rust-tower-service-0.3.3
                                                        rust-tracing-0.1.44
                                                        rust-tracing-attributes-0.1.31
                                                        rust-tracing-core-0.1.36
                                                        rust-tracing-log-0.1.4
                                                        rust-tracing-log-0.2.0
                                                        rust-tracing-opentelemetry-0.21.0
                                                        rust-tracing-opentelemetry-0.22.0
                                                        rust-tracing-opentelemetry-0.23.0
                                                        rust-tracing-opentelemetry-0.24.0
                                                        rust-tracing-opentelemetry-0.25.0
                                                        rust-tracing-opentelemetry-0.26.0
                                                        rust-tracing-opentelemetry-0.27.0
                                                        rust-tracing-opentelemetry-0.28.0
                                                        rust-tracing-opentelemetry-0.29.0
                                                        rust-tracing-opentelemetry-0.30.0
                                                        rust-tracing-opentelemetry-0.31.0
                                                        rust-tracing-subscriber-0.3.23
                                                        rust-try-lock-0.2.5
                                                        rust-unicase-2.9.0
                                                        rust-unicode-ident-1.0.24
                                                        rust-unicode-xid-0.2.6
                                                        rust-untrusted-0.9.0
                                                        rust-url-2.5.8
                                                        rust-urlencoding-2.1.3
                                                        rust-utf8-iter-1.0.4
                                                        rust-valuable-0.1.1
                                                        rust-vcpkg-0.2.15
                                                        rust-want-0.3.1
                                                        rust-wasi-0.11.1+wasi-snapshot-preview1
                                                        rust-wasip2-1.0.2+wasi-0.2.9
                                                        rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                                                        rust-wasm-bindgen-0.2.115
                                                        rust-wasm-bindgen-futures-0.4.65
                                                        rust-wasm-bindgen-macro-0.2.115
                                                        rust-wasm-bindgen-macro-support-0.2.115
                                                        rust-wasm-bindgen-shared-0.2.115
                                                        rust-wasm-encoder-0.244.0
                                                        rust-wasm-metadata-0.244.0
                                                        rust-wasmparser-0.244.0
                                                        rust-wasmtimer-0.4.3
                                                        rust-web-sys-0.3.92
                                                        rust-web-time-0.2.4
                                                        rust-web-time-1.1.0
                                                        rust-webpki-roots-1.0.6
                                                        rust-windows-core-0.62.2
                                                        rust-windows-implement-0.60.2
                                                        rust-windows-interface-0.59.3
                                                        rust-windows-link-0.2.1
                                                        rust-windows-registry-0.6.1
                                                        rust-windows-result-0.4.1
                                                        rust-windows-strings-0.5.1
                                                        rust-windows-sys-0.52.0
                                                        rust-windows-sys-0.60.2
                                                        rust-windows-sys-0.61.2
                                                        rust-windows-targets-0.52.6
                                                        rust-windows-targets-0.53.5
                                                        rust-windows-aarch64-gnullvm-0.52.6
                                                        rust-windows-aarch64-gnullvm-0.53.1
                                                        rust-windows-aarch64-msvc-0.52.6
                                                        rust-windows-aarch64-msvc-0.53.1
                                                        rust-windows-i686-gnu-0.52.6
                                                        rust-windows-i686-gnu-0.53.1
                                                        rust-windows-i686-gnullvm-0.52.6
                                                        rust-windows-i686-gnullvm-0.53.1
                                                        rust-windows-i686-msvc-0.52.6
                                                        rust-windows-i686-msvc-0.53.1
                                                        rust-windows-x86-64-gnu-0.52.6
                                                        rust-windows-x86-64-gnu-0.53.1
                                                        rust-windows-x86-64-gnullvm-0.52.6
                                                        rust-windows-x86-64-gnullvm-0.53.1
                                                        rust-windows-x86-64-msvc-0.52.6
                                                        rust-windows-x86-64-msvc-0.53.1
                                                        rust-wiremock-0.6.5
                                                        rust-wit-bindgen-0.51.0
                                                        rust-wit-bindgen-core-0.51.0
                                                        rust-wit-bindgen-rust-0.51.0
                                                        rust-wit-bindgen-rust-macro-0.51.0
                                                        rust-wit-component-0.244.0
                                                        rust-wit-parser-0.244.0
                                                        rust-writeable-0.6.2
                                                        rust-yoke-0.8.1
                                                        rust-yoke-derive-0.8.1
                                                        rust-zerocopy-0.8.48
                                                        rust-zerocopy-derive-0.8.48
                                                        rust-zerofrom-0.1.6
                                                        rust-zerofrom-derive-0.1.6
                                                        rust-zeroize-1.8.2
                                                        rust-zerotrie-0.2.3
                                                        rust-zerovec-0.11.5
                                                        rust-zerovec-derive-0.11.2
                                                        rust-zmij-1.0.21))
                     (rust-steel-for-any =>
                                         (list rust-abi-stable-0.11.3
                                          rust-abi-stable-derive-0.11.3
                                          rust-abi-stable-shared-0.11.0
                                          rust-adler2-2.0.1
                                          rust-ahash-0.8.12
                                          rust-aho-corasick-1.1.4
                                          rust-allocator-api2-0.2.21
                                          rust-android-system-properties-0.1.5
                                          rust-anes-0.1.6
                                          rust-anstream-0.6.21
                                          rust-anstyle-1.0.13
                                          rust-anstyle-parse-0.2.7
                                          rust-anstyle-query-1.1.5
                                          rust-anstyle-wincon-3.0.11
                                          rust-anyhow-1.0.101
                                          rust-anymap3-1.0.1
                                          rust-ar-archive-writer-0.2.0
                                          rust-arbitrary-1.4.2
                                          rust-arc-swap-1.8.1
                                          rust-arrayvec-0.5.2
                                          rust-as-derive-utils-0.11.0
                                          rust-async-channel-1.9.0
                                          rust-async-channel-2.5.0
                                          rust-async-ffi-0.5.0
                                          rust-async-trait-0.1.89
                                          rust-auto-impl-1.3.0
                                          rust-autocfg-1.5.0
                                          rust-aws-lc-rs-1.15.4
                                          rust-aws-lc-sys-0.37.1
                                          rust-axum-0.6.20
                                          rust-axum-core-0.3.4
                                          rust-base64-0.13.1
                                          rust-base64-0.21.7
                                          rust-base64-0.22.1
                                          rust-bigdecimal-0.4.10
                                          rust-bincode-1.3.3
                                          rust-bit-set-0.8.0
                                          rust-bit-vec-0.8.0
                                          rust-bitflags-1.3.2
                                          rust-bitflags-2.10.0
                                          rust-bitmaps-2.1.0
                                          rust-bitmaps-3.2.1
                                          rust-block-buffer-0.10.4
                                          rust-block2-0.6.2
                                          rust-bstr-1.12.1
                                          rust-bumpalo-3.19.1
                                          rust-bytemuck-1.25.0
                                          rust-byteorder-1.5.0
                                          rust-bytes-1.11.1
                                          rust-camino-1.2.2
                                          rust-cargo-platform-0.1.7
                                          rust-cargo-platform-0.2.0
                                          rust-cargo-platform-0.3.2
                                          rust-cargo-util-schemas-0.2.0
                                          rust-cargo-metadata-0.20.0
                                          rust-cargo-metadata-0.23.1
                                          rust-cast-0.3.0
                                          rust-castaway-0.1.2
                                          rust-castaway-0.2.4
                                          rust-cc-1.2.55
                                          rust-cfg-if-1.0.4
                                          rust-cfg-aliases-0.1.1
                                          rust-cfg-aliases-0.2.1
                                          rust-chrono-0.4.43
                                          rust-ciborium-0.2.2
                                          rust-ciborium-io-0.2.2
                                          rust-ciborium-ll-0.2.2
                                          rust-clap-4.5.58
                                          rust-clap-builder-4.5.58
                                          rust-clap-complete-4.5.66
                                          rust-clap-derive-4.5.55
                                          rust-clap-lex-1.0.0
                                          rust-clipboard-win-5.4.1
                                          rust-cmake-0.1.57
                                          rust-codegen-0.2.0
                                          rust-codespan-reporting-0.11.1
                                          rust-colorchoice-1.0.4
                                          rust-colored-3.1.1
                                          rust-compact-str-0.8.1
                                          rust-concurrent-queue-2.5.0
                                          rust-const-panic-0.2.15
                                          rust-convert-case-0.10.0
                                          rust-coolor-1.1.0
                                          rust-core-foundation-0.9.4
                                          rust-core-foundation-sys-0.8.7
                                          rust-core-extensions-1.5.4
                                          rust-core-extensions-proc-macros-1.5.4
                                          rust-cpufeatures-0.2.17
                                          rust-cranelift-0.119.1
                                          rust-cranelift-assembler-x64-0.119.1
                                          rust-cranelift-assembler-x64-meta-0.119.1
                                          rust-cranelift-bforest-0.119.1
                                          rust-cranelift-bitset-0.119.1
                                          rust-cranelift-codegen-0.119.1
                                          rust-cranelift-codegen-meta-0.119.1
                                          rust-cranelift-codegen-shared-0.119.1
                                          rust-cranelift-control-0.119.1
                                          rust-cranelift-entity-0.119.1
                                          rust-cranelift-frontend-0.119.1
                                          rust-cranelift-isle-0.119.1
                                          rust-cranelift-jit-0.119.1
                                          rust-cranelift-module-0.119.1
                                          rust-cranelift-native-0.119.1
                                          rust-cranelift-srcgen-0.119.1
                                          rust-crc32fast-1.5.0
                                          rust-criterion-0.5.1
                                          rust-criterion-plot-0.5.0
                                          rust-crokey-1.4.0
                                          rust-crokey-proc-macros-1.4.0
                                          rust-crossbeam-0.8.4
                                          rust-crossbeam-channel-0.5.15
                                          rust-crossbeam-deque-0.8.6
                                          rust-crossbeam-epoch-0.9.18
                                          rust-crossbeam-queue-0.3.12
                                          rust-crossbeam-utils-0.8.21
                                          rust-crossterm-0.29.0
                                          rust-crossterm-winapi-0.9.1
                                          rust-crunchy-0.2.4
                                          rust-crypto-common-0.1.7
                                          rust-ctrlc-3.5.2
                                          rust-curl-0.4.49
                                          rust-curl-sys-0.4.85+curl-8.18.0
                                          rust-darling-0.20.11
                                          rust-darling-core-0.20.11
                                          rust-darling-macro-0.20.11
                                          rust-dashmap-5.5.3
                                          rust-dashmap-6.1.0
                                          rust-deranged-0.5.6
                                          rust-derive-builder-0.20.2
                                          rust-derive-builder-core-0.20.2
                                          rust-derive-builder-macro-0.20.2
                                          rust-derive-more-2.1.1
                                          rust-derive-more-impl-2.1.1
                                          rust-diff-0.1.13
                                          rust-digest-0.10.7
                                          rust-dispatch2-0.3.0
                                          rust-displaydoc-0.2.5
                                          rust-document-features-0.2.12
                                          rust-dunce-1.0.5
                                          rust-either-1.15.0
                                          rust-encoding-rs-0.8.35
                                          rust-endian-type-0.1.2
                                          rust-env-home-0.1.0
                                          rust-env-logger-0.10.2
                                          rust-equivalent-1.0.2
                                          rust-erased-serde-0.4.9
                                          rust-errno-0.3.14
                                          rust-error-code-3.3.2
                                          rust-event-listener-2.5.3
                                          rust-event-listener-5.4.1
                                          rust-event-listener-strategy-0.5.4
                                          rust-fallible-iterator-0.3.0
                                          rust-fallible-streaming-iterator-0.1.9
                                          rust-fastrand-1.9.0
                                          rust-fastrand-2.3.0
                                          rust-fd-lock-4.0.4
                                          rust-find-msvc-tools-0.1.9
                                          rust-flate2-1.1.9
                                          rust-fnv-1.0.7
                                          rust-foldhash-0.1.5
                                          rust-form-urlencoded-1.2.2
                                          rust-fs-extra-1.3.0
                                          rust-futures-0.3.31
                                          rust-futures-channel-0.3.31
                                          rust-futures-core-0.3.31
                                          rust-futures-executor-0.3.31
                                          rust-futures-io-0.3.31
                                          rust-futures-lite-1.13.0
                                          rust-futures-macro-0.3.31
                                          rust-futures-sink-0.3.31
                                          rust-futures-task-0.3.31
                                          rust-futures-util-0.3.31
                                          rust-generational-arena-0.2.9
                                          rust-generic-array-0.14.7
                                          rust-generic-singleton-0.5.1
                                          rust-getopts-0.2.24
                                          rust-getrandom-0.2.17
                                          rust-getrandom-0.3.4
                                          rust-getrandom-0.4.1
                                          rust-gimli-0.31.1
                                          rust-git2-0.20.4
                                          rust-glob-0.3.3
                                          rust-globset-0.4.18
                                          rust-half-2.7.1
                                          rust-hashbrown-0.12.3
                                          rust-hashbrown-0.14.5
                                          rust-hashbrown-0.15.5
                                          rust-hashbrown-0.16.1
                                          rust-hashlink-0.9.1
                                          rust-heck-0.5.0
                                          rust-hermit-abi-0.5.2
                                          rust-home-0.5.12
                                          rust-http-0.2.12
                                          rust-http-1.4.0
                                          rust-http-body-0.4.6
                                          rust-httparse-1.10.1
                                          rust-httpdate-1.0.3
                                          rust-humantime-2.3.0
                                          rust-hyper-0.14.32
                                          rust-iana-time-zone-0.1.65
                                          rust-iana-time-zone-haiku-0.1.2
                                          rust-icu-casemap-2.1.1
                                          rust-icu-casemap-data-2.1.1
                                          rust-icu-collections-2.1.1
                                          rust-icu-locale-core-2.1.1
                                          rust-icu-normalizer-2.1.1
                                          rust-icu-normalizer-data-2.1.1
                                          rust-icu-properties-2.1.2
                                          rust-icu-properties-data-2.1.2
                                          rust-icu-provider-2.1.1
                                          rust-id-arena-2.3.0
                                          rust-ident-case-1.0.1
                                          rust-idna-1.1.0
                                          rust-idna-adapter-1.2.1
                                          rust-ignore-0.4.25
                                          rust-im-15.1.0
                                          rust-im-lists-0.12.1
                                          rust-im-rc-15.1.0
                                          rust-imbl-sized-chunks-0.1.3
                                          rust-indexmap-1.9.3
                                          rust-indexmap-2.13.0
                                          rust-instant-0.1.13
                                          rust-is-terminal-0.4.17
                                          rust-is-terminal-polyfill-1.70.2
                                          rust-isahc-1.7.2
                                          rust-itertools-0.10.5
                                          rust-itoa-1.0.17
                                          rust-jobserver-0.1.34
                                          rust-js-sys-0.3.85
                                          rust-lasso-0.7.3
                                          rust-lazy-regex-3.6.0
                                          rust-lazy-regex-proc-macros-3.6.0
                                          rust-lazy-static-1.5.0
                                          rust-leb128fmt-0.1.0
                                          rust-libc-0.2.180
                                          rust-libgit2-sys-0.18.3+1.9.2
                                          rust-libloading-0.7.4
                                          rust-libm-0.2.16
                                          rust-libmimalloc-sys-0.1.44
                                          rust-libnghttp2-sys-0.1.11+1.64.0
                                          rust-libsqlite3-sys-0.30.1
                                          rust-libssh2-sys-0.3.1
                                          rust-libz-sys-1.1.23
                                          rust-linked-hash-map-0.5.6
                                          rust-linux-raw-sys-0.11.0
                                          rust-litemap-0.8.1
                                          rust-litrs-1.0.0
                                          rust-lock-api-0.4.14
                                          rust-log-0.4.29
                                          rust-lsp-types-0.94.1
                                          rust-mach2-0.4.3
                                          rust-matchit-0.7.3
                                          rust-md-5-0.10.6
                                          rust-memchr-2.8.0
                                          rust-mimalloc-0.1.48
                                          rust-mime-0.3.17
                                          rust-minimad-0.13.1
                                          rust-miniz-oxide-0.8.9
                                          rust-mio-1.1.1
                                          rust-nibble-vec-0.1.0
                                          rust-nix-0.28.0
                                          rust-nix-0.31.1
                                          rust-num-bigint-0.4.6
                                          rust-num-conv-0.2.0
                                          rust-num-integer-0.1.46
                                          rust-num-rational-0.4.2
                                          rust-num-traits-0.2.19
                                          rust-num-threads-0.1.7
                                          rust-objc2-0.6.3
                                          rust-objc2-encode-4.1.0
                                          rust-object-0.32.2
                                          rust-once-cell-1.21.3
                                          rust-once-cell-polyfill-1.70.2
                                          rust-onig-6.5.1
                                          rust-onig-sys-69.9.1
                                          rust-oorandom-11.1.5
                                          rust-openssl-probe-0.1.6
                                          rust-openssl-src-300.5.5+3.5.5
                                          rust-openssl-sys-0.9.111
                                          rust-ordered-float-2.10.1
                                          rust-ordered-float-5.1.0
                                          rust-parking-2.2.1
                                          rust-parking-lot-0.12.5
                                          rust-parking-lot-core-0.9.12
                                          rust-paste-1.0.15
                                          rust-percent-encoding-2.3.2
                                          rust-pin-project-1.1.10
                                          rust-pin-project-internal-1.1.10
                                          rust-pin-project-lite-0.2.16
                                          rust-pin-utils-0.1.0
                                          rust-pkg-config-0.3.32
                                          rust-plist-1.8.0
                                          rust-plotters-0.3.7
                                          rust-plotters-backend-0.3.7
                                          rust-plotters-svg-0.3.7
                                          rust-polling-2.8.0
                                          rust-polling-3.11.0
                                          rust-potential-utf-0.1.4
                                          rust-powerfmt-0.2.0
                                          rust-ppv-lite86-0.2.21
                                          rust-pretty-0.12.5
                                          rust-pretty-assertions-1.4.1
                                          rust-prettyplease-0.2.37
                                          rust-proc-macro2-1.0.106
                                          rust-proptest-1.10.0
                                          rust-psm-0.1.28
                                          rust-pulldown-cmark-0.11.3
                                          rust-pulldown-cmark-escape-0.11.0
                                          rust-quick-error-1.2.3
                                          rust-quick-xml-0.38.4
                                          rust-quote-1.0.44
                                          rust-r-efi-5.3.0
                                          rust-radix-trie-0.2.1
                                          rust-rand-0.8.5
                                          rust-rand-0.9.2
                                          rust-rand-chacha-0.3.1
                                          rust-rand-chacha-0.9.0
                                          rust-rand-core-0.6.4
                                          rust-rand-core-0.9.5
                                          rust-rand-xorshift-0.4.0
                                          rust-rand-xoshiro-0.6.0
                                          rust-rand-xoshiro-0.7.0
                                          rust-rayon-1.11.0
                                          rust-rayon-core-1.13.0
                                          rust-redox-syscall-0.5.18
                                          rust-regalloc2-0.11.2
                                          rust-regex-1.12.3
                                          rust-regex-automata-0.4.14
                                          rust-regex-syntax-0.8.9
                                          rust-region-3.0.2
                                          rust-repr-offset-0.2.2
                                          rust-ring-0.16.20
                                          rust-ring-0.17.14
                                          rust-ropey-1.6.1
                                          rust-rusqlite-0.32.1
                                          rust-rustc-hash-2.1.1
                                          rust-rustc-version-0.4.1
                                          rust-rustix-1.1.3
                                          rust-rustls-0.20.9
                                          rust-rustls-0.23.36
                                          rust-rustls-native-certs-0.6.3
                                          rust-rustls-pemfile-1.0.4
                                          rust-rustls-pki-types-1.14.0
                                          rust-rustls-webpki-0.103.9
                                          rust-rustversion-1.0.22
                                          rust-rusty-fork-0.3.1
                                          rust-rustyline-14.0.0
                                          rust-rustyline-derive-0.10.0
                                          rust-ryu-1.0.23
                                          rust-safe-arch-0.7.4
                                          rust-same-file-1.0.6
                                          rust-schannel-0.1.28
                                          rust-scopeguard-1.2.0
                                          rust-sct-0.7.1
                                          rust-security-framework-2.11.1
                                          rust-security-framework-sys-2.15.0
                                          rust-semver-1.0.27
                                          rust-serde-1.0.228
                                          rust-serde-untagged-0.1.9
                                          rust-serde-value-0.7.0
                                          rust-serde-core-1.0.228
                                          rust-serde-derive-1.0.228
                                          rust-serde-json-1.0.149
                                          rust-serde-path-to-error-0.1.20
                                          rust-serde-repr-0.1.20
                                          rust-serde-spanned-0.6.9
                                          rust-serde-urlencoded-0.7.1
                                          rust-sha1-0.10.6
                                          rust-shared-vector-0.4.5
                                          rust-shlex-1.3.0
                                          rust-signal-hook-0.3.18
                                          rust-signal-hook-mio-0.2.5
                                          rust-signal-hook-registry-1.4.8
                                          rust-simd-adler32-0.3.8
                                          rust-sized-chunks-0.6.5
                                          rust-slab-0.4.12
                                          rust-sluice-0.5.5
                                          rust-smallvec-1.15.1
                                          rust-snmalloc-rs-0.3.8
                                          rust-snmalloc-sys-0.3.8
                                          rust-socket2-0.5.10
                                          rust-socket2-0.6.2
                                          rust-spin-0.5.2
                                          rust-stable-deref-trait-1.2.1
                                          rust-stacker-0.1.23
                                          rust-static-assertions-1.1.0
                                          rust-steel-imbl-7.1.0
                                          rust-str-indices-0.4.4
                                          rust-strict-0.2.0
                                          rust-strsim-0.11.1
                                          rust-subtle-2.6.1
                                          rust-syn-1.0.109
                                          rust-syn-2.0.115
                                          rust-sync-wrapper-0.1.2
                                          rust-synstructure-0.13.2
                                          rust-syntect-5.3.0
                                          rust-sys-info-0.9.1
                                          rust-target-lexicon-0.13.4
                                          rust-tempfile-3.25.0
                                          rust-termcolor-1.4.1
                                          rust-termimad-0.31.3
                                          rust-thin-vec-0.2.14
                                          rust-thiserror-1.0.69
                                          rust-thiserror-2.0.18
                                          rust-thiserror-impl-1.0.69
                                          rust-thiserror-impl-2.0.18
                                          rust-time-0.3.47
                                          rust-time-core-0.1.8
                                          rust-time-macros-0.2.27
                                          rust-tinystr-0.8.2
                                          rust-tinytemplate-1.2.1
                                          rust-tokio-1.49.0
                                          rust-tokio-macros-2.6.0
                                          rust-tokio-util-0.7.18
                                          rust-toml-0.8.23
                                          rust-toml-datetime-0.6.11
                                          rust-toml-edit-0.22.27
                                          rust-toml-write-0.1.2
                                          rust-tower-0.4.13
                                          rust-tower-layer-0.3.3
                                          rust-tower-lsp-0.20.0
                                          rust-tower-lsp-macros-0.9.0
                                          rust-tower-service-0.3.3
                                          rust-tracing-0.1.44
                                          rust-tracing-attributes-0.1.31
                                          rust-tracing-core-0.1.36
                                          rust-tracing-futures-0.2.5
                                          rust-triomphe-0.1.15
                                          rust-try-lock-0.2.5
                                          rust-tstr-0.2.4
                                          rust-tstr-proc-macros-0.2.2
                                          rust-tungstenite-0.18.0
                                          rust-typed-arena-2.0.2
                                          rust-typeid-1.0.3
                                          rust-typenum-1.19.0
                                          rust-typewit-1.14.2
                                          rust-unarray-0.1.4
                                          rust-unicase-2.9.0
                                          rust-unicode-ident-1.0.23
                                          rust-unicode-segmentation-1.12.0
                                          rust-unicode-width-0.1.14
                                          rust-unicode-width-0.2.2
                                          rust-unicode-xid-0.2.6
                                          rust-untrusted-0.7.1
                                          rust-untrusted-0.9.0
                                          rust-ureq-2.12.1
                                          rust-ureq-3.2.0
                                          rust-ureq-proto-0.5.3
                                          rust-url-2.5.8
                                          rust-urlencoding-2.1.3
                                          rust-utf-8-0.7.6
                                          rust-utf8-iter-1.0.4
                                          rust-utf8parse-0.2.2
                                          rust-vcpkg-0.2.15
                                          rust-vergen-9.1.0
                                          rust-vergen-lib-9.1.0
                                          rust-version-check-0.9.5
                                          rust-wait-timeout-0.2.1
                                          rust-waker-fn-1.2.0
                                          rust-walkdir-2.5.0
                                          rust-want-0.3.1
                                          rust-wasi-0.11.1+wasi-snapshot-preview1
                                          rust-wasip2-1.0.2+wasi-0.2.9
                                          rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                                          rust-wasm-bindgen-0.2.108
                                          rust-wasm-bindgen-macro-0.2.108
                                          rust-wasm-bindgen-macro-support-0.2.108
                                          rust-wasm-bindgen-shared-0.2.108
                                          rust-wasm-encoder-0.244.0
                                          rust-wasm-metadata-0.244.0
                                          rust-wasmparser-0.244.0
                                          rust-wasmtime-jit-icache-coherence-32.0.1
                                          rust-weak-table-0.3.2
                                          rust-web-sys-0.3.85
                                          rust-webpki-0.22.4
                                          rust-webpki-roots-0.26.11
                                          rust-webpki-roots-1.0.6
                                          rust-which-7.0.3
                                          rust-which-8.0.0
                                          rust-wide-0.7.33
                                          rust-winapi-0.3.9
                                          rust-winapi-i686-pc-windows-gnu-0.4.0
                                          rust-winapi-util-0.1.11
                                          rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                          rust-windows-core-0.62.2
                                          rust-windows-implement-0.60.2
                                          rust-windows-interface-0.59.3
                                          rust-windows-link-0.2.1
                                          rust-windows-result-0.4.1
                                          rust-windows-strings-0.5.1
                                          rust-windows-sys-0.48.0
                                          rust-windows-sys-0.52.0
                                          rust-windows-sys-0.59.0
                                          rust-windows-sys-0.60.2
                                          rust-windows-sys-0.61.2
                                          rust-windows-targets-0.48.5
                                          rust-windows-targets-0.52.6
                                          rust-windows-targets-0.53.5
                                          rust-windows-aarch64-gnullvm-0.48.5
                                          rust-windows-aarch64-gnullvm-0.52.6
                                          rust-windows-aarch64-gnullvm-0.53.1
                                          rust-windows-aarch64-msvc-0.48.5
                                          rust-windows-aarch64-msvc-0.52.6
                                          rust-windows-aarch64-msvc-0.53.1
                                          rust-windows-i686-gnu-0.48.5
                                          rust-windows-i686-gnu-0.52.6
                                          rust-windows-i686-gnu-0.53.1
                                          rust-windows-i686-gnullvm-0.52.6
                                          rust-windows-i686-gnullvm-0.53.1
                                          rust-windows-i686-msvc-0.48.5
                                          rust-windows-i686-msvc-0.52.6
                                          rust-windows-i686-msvc-0.53.1
                                          rust-windows-x86-64-gnu-0.48.5
                                          rust-windows-x86-64-gnu-0.52.6
                                          rust-windows-x86-64-gnu-0.53.1
                                          rust-windows-x86-64-gnullvm-0.48.5
                                          rust-windows-x86-64-gnullvm-0.52.6
                                          rust-windows-x86-64-gnullvm-0.53.1
                                          rust-windows-x86-64-msvc-0.48.5
                                          rust-windows-x86-64-msvc-0.52.6
                                          rust-windows-x86-64-msvc-0.53.1
                                          rust-winnow-0.7.14
                                          rust-winsafe-0.0.19
                                          rust-wit-bindgen-0.51.0
                                          rust-wit-bindgen-core-0.51.0
                                          rust-wit-bindgen-rust-0.51.0
                                          rust-wit-bindgen-rust-macro-0.51.0
                                          rust-wit-component-0.244.0
                                          rust-wit-parser-0.244.0
                                          rust-writeable-0.6.2
                                          rust-xdg-3.0.0
                                          rust-yaml-rust-0.4.5
                                          rust-yansi-1.0.1
                                          rust-yoke-0.8.1
                                          rust-yoke-derive-0.8.1
                                          rust-zerocopy-0.8.39
                                          rust-zerocopy-derive-0.8.39
                                          rust-zerofrom-0.1.6
                                          rust-zerofrom-derive-0.1.6
                                          rust-zeroize-1.8.2
                                          rust-zerotrie-0.2.3
                                          rust-zerovec-0.11.5
                                          rust-zerovec-derive-0.11.2
                                          rust-zmij-1.0.21))
                     (rust-uv-for-pixi =>
                                       (list rust-addr2line-0.24.2
                                        rust-adler2-2.0.1
                                        rust-aes-0.8.4
                                        rust-aho-corasick-1.1.3
                                        rust-allocator-api2-0.2.21
                                        rust-ambient-id-0.0.5
                                        rust-anes-0.1.6
                                        rust-anstream-0.6.21
                                        rust-anstyle-1.0.11
                                        rust-anstyle-parse-0.2.7
                                        rust-anstyle-query-1.1.3
                                        rust-anstyle-wincon-3.0.9
                                        rust-anyhow-1.0.100
                                        rust-approx-0.5.1
                                        rust-arbitrary-1.4.1
                                        rust-arcstr-1.2.0
                                        rust-arrayref-0.3.9
                                        rust-arrayvec-0.7.6
                                        rust-assert-json-diff-2.0.2
                                        rust-assert-cmd-2.0.17
                                        rust-assert-fs-1.1.3
                                        rust-astral-tokio-tar-0.5.6
                                        rust-async-broadcast-0.7.2
                                        rust-async-channel-2.5.0
                                        rust-async-compression-0.4.19
                                        rust-async-recursion-1.1.1
                                        rust-async-trait-0.1.89
                                        rust-async-http-range-reader-0.9.1
                                        rust-async-zip-0.0.17.285e487
                                        rust-atomic-waker-1.1.2
                                        rust-autocfg-1.5.0
                                        rust-axoasset-1.3.0
                                        rust-axoprocess-0.2.1
                                        rust-axotag-0.3.0
                                        rust-axoupdater-0.9.1
                                        rust-backon-1.5.2
                                        rust-backtrace-0.3.75
                                        rust-base64-0.21.7
                                        rust-base64-0.22.1
                                        rust-bindgen-0.72.1
                                        rust-bisection-0.1.0
                                        rust-bitflags-1.3.2
                                        rust-bitflags-2.9.4
                                        rust-blake2-0.10.6
                                        rust-block-buffer-0.10.4
                                        rust-block-padding-0.3.3
                                        rust-boxcar-0.2.14
                                        rust-bstr-1.12.0
                                        rust-bumpalo-3.19.0
                                        rust-bytecheck-0.8.2
                                        rust-bytecheck-derive-0.8.2
                                        rust-bytemuck-1.23.1
                                        rust-byteorder-1.5.0
                                        rust-byteorder-lite-0.1.0
                                        rust-bytes-1.10.1
                                        rust-bzip2-0.5.2
                                        rust-bzip2-sys-0.1.13+1.0.8
                                        rust-camino-1.1.10
                                        rust-cargo-util-0.2.23
                                        rust-cast-0.3.0
                                        rust-cbc-0.1.2
                                        rust-cc-1.2.30
                                        rust-cexpr-0.6.0
                                        rust-cfg-if-1.0.1
                                        rust-cfg-aliases-0.2.1
                                        rust-charset-0.1.5
                                        rust-ciborium-0.2.2
                                        rust-ciborium-io-0.2.2
                                        rust-ciborium-ll-0.2.2
                                        rust-cipher-0.4.4
                                        rust-clang-sys-1.8.1
                                        rust-clap-4.5.48
                                        rust-clap-builder-4.5.48
                                        rust-clap-complete-4.5.55
                                        rust-clap-complete-command-0.6.1
                                        rust-clap-complete-nushell-4.5.8
                                        rust-clap-derive-4.5.47
                                        rust-clap-lex-0.7.5
                                        rust-codspeed-4.0.4
                                        rust-codspeed-criterion-compat-4.0.4
                                        rust-codspeed-criterion-compat-walltime-4.0.4
                                        rust-color-quant-1.1.0
                                        rust-colorchoice-1.0.4
                                        rust-colored-2.2.0
                                        rust-concurrent-queue-2.5.0
                                        rust-configparser-3.1.0
                                        rust-console-0.15.11
                                        rust-console-0.16.1
                                        rust-const-oid-0.9.6
                                        rust-const-random-0.1.18
                                        rust-const-random-macro-0.1.16
                                        rust-core-foundation-0.9.4
                                        rust-core-foundation-0.10.1
                                        rust-core-foundation-sys-0.8.7
                                        rust-cpufeatures-0.2.17
                                        rust-crc-3.3.0
                                        rust-crc-catalog-2.4.0
                                        rust-crc32fast-1.5.0
                                        rust-criterion-plot-0.5.0
                                        rust-crossbeam-deque-0.8.6
                                        rust-crossbeam-epoch-0.9.18
                                        rust-crossbeam-utils-0.8.21
                                        rust-crunchy-0.2.4
                                        rust-crypto-common-0.1.6
                                        rust-csv-1.3.1
                                        rust-csv-core-0.1.12
                                        rust-ctrlc-3.5.0
                                        rust-dashmap-6.1.0
                                        rust-data-encoding-2.9.0
                                        rust-data-url-0.2.0
                                        rust-deadpool-0.12.3
                                        rust-deadpool-runtime-0.1.4
                                        rust-derive-arbitrary-1.4.1
                                        rust-diff-0.1.13
                                        rust-difflib-0.4.0
                                        rust-digest-0.10.7
                                        rust-dirs-6.0.0
                                        rust-dirs-sys-0.5.0
                                        rust-dispatch-0.2.0
                                        rust-displaydoc-0.2.5
                                        rust-dlv-list-0.5.2
                                        rust-doc-comment-0.3.3
                                        rust-dotenvy-0.15.7
                                        rust-dunce-1.0.5
                                        rust-dyn-clone-1.0.19
                                        rust-either-1.15.0
                                        rust-encode-unicode-1.0.0
                                        rust-encoding-rs-0.8.35
                                        rust-encoding-rs-io-0.1.7
                                        rust-endi-1.1.0
                                        rust-enumflags2-0.7.12
                                        rust-enumflags2-derive-0.7.12
                                        rust-env-filter-0.1.3
                                        rust-env-home-0.1.0
                                        rust-env-logger-0.11.8
                                        rust-equivalent-1.0.2
                                        rust-erased-serde-0.4.6
                                        rust-errno-0.3.13
                                        rust-etcetera-0.10.0
                                        rust-event-listener-5.4.0
                                        rust-event-listener-strategy-0.5.4
                                        rust-fastrand-2.3.0
                                        rust-fdeflate-0.3.7
                                        rust-filetime-0.2.26
                                        rust-fixedbitset-0.5.7
                                        rust-flate2-1.1.4
                                        rust-float-cmp-0.9.0
                                        rust-float-cmp-0.10.0
                                        rust-fnv-1.0.7
                                        rust-foldhash-0.1.5
                                        rust-foldhash-0.2.0
                                        rust-fontconfig-parser-0.5.8
                                        rust-fontdb-0.12.0
                                        rust-form-urlencoded-1.2.2
                                        rust-fs-err-3.1.3
                                        rust-fs2-0.4.3
                                        rust-futures-0.3.31
                                        rust-futures-channel-0.3.31
                                        rust-futures-core-0.3.31
                                        rust-futures-executor-0.3.31
                                        rust-futures-io-0.3.31
                                        rust-futures-lite-2.6.0
                                        rust-futures-macro-0.3.31
                                        rust-futures-sink-0.3.31
                                        rust-futures-task-0.3.31
                                        rust-futures-util-0.3.31
                                        rust-generic-array-0.14.7
                                        rust-getrandom-0.2.16
                                        rust-getrandom-0.3.3
                                        rust-gif-0.12.0
                                        rust-gimli-0.31.1
                                        rust-glob-0.3.3
                                        rust-globset-0.4.17
                                        rust-globwalk-0.9.1
                                        rust-gloo-timers-0.3.0
                                        rust-goblin-0.10.3
                                        rust-h2-0.4.12
                                        rust-half-2.6.0
                                        rust-hashbrown-0.14.5
                                        rust-hashbrown-0.15.5
                                        rust-hashbrown-0.16.0
                                        rust-heck-0.5.0
                                        rust-hermit-abi-0.5.2
                                        rust-hex-0.4.3
                                        rust-hkdf-0.12.4
                                        rust-hmac-0.12.1
                                        rust-home-0.5.11
                                        rust-homedir-0.3.6
                                        rust-html-escape-0.2.13
                                        rust-http-1.3.1
                                        rust-http-body-1.0.1
                                        rust-http-body-util-0.1.3
                                        rust-http-content-range-0.2.3
                                        rust-httparse-1.10.1
                                        rust-httpdate-1.0.3
                                        rust-hyper-1.7.0
                                        rust-hyper-rustls-0.27.7
                                        rust-hyper-util-0.1.16
                                        rust-icu-collections-2.0.0
                                        rust-icu-locale-core-2.0.0
                                        rust-icu-normalizer-2.0.0
                                        rust-icu-normalizer-data-2.0.0
                                        rust-icu-properties-2.0.1
                                        rust-icu-properties-data-2.0.1
                                        rust-icu-provider-2.0.0
                                        rust-idna-1.1.0
                                        rust-idna-adapter-1.2.1
                                        rust-ignore-0.4.24
                                        rust-image-0.25.6
                                        rust-imagesize-0.11.0
                                        rust-indexmap-2.10.0
                                        rust-indicatif-0.18.0
                                        rust-indoc-2.0.6
                                        rust-inout-0.1.4
                                        rust-insta-1.43.2
                                        rust-io-uring-0.7.9
                                        rust-ipnet-2.11.0
                                        rust-iri-string-0.7.8
                                        rust-is-docker-0.2.0
                                        rust-is-terminal-0.4.16
                                        rust-is-wsl-0.4.0
                                        rust-is-ci-1.2.0
                                        rust-is-terminal-polyfill-1.70.1
                                        rust-itertools-0.10.5
                                        rust-itertools-0.13.0
                                        rust-itertools-0.14.0
                                        rust-itoa-1.0.15
                                        rust-jiff-0.2.15
                                        rust-jiff-static-0.2.15
                                        rust-jiff-tzdb-0.1.4
                                        rust-jiff-tzdb-platform-0.1.3
                                        rust-jobserver-0.1.33
                                        rust-jpeg-decoder-0.3.2
                                        rust-js-sys-0.3.77
                                        rust-junction-1.2.0
                                        rust-kurbo-0.8.3
                                        rust-kurbo-0.9.5
                                        rust-lazy-static-1.5.0
                                        rust-libc-0.2.175
                                        rust-libloading-0.8.9
                                        rust-libmimalloc-sys-0.1.43
                                        rust-libredox-0.1.6
                                        rust-libz-rs-sys-0.5.1
                                        rust-linux-raw-sys-0.4.15
                                        rust-linux-raw-sys-0.9.4
                                        rust-litemap-0.8.0
                                        rust-lock-api-0.4.13
                                        rust-log-0.4.27
                                        rust-lru-slab-0.1.2
                                        rust-lzma-rs-0.3.0
                                        rust-lzma-sys-0.1.20
                                        rust-mailparse-0.16.1
                                        rust-markdown-1.0.0
                                        rust-matchers-0.2.0
                                        rust-md-5-0.10.6
                                        rust-memchr-2.7.6
                                        rust-memmap2-0.5.10
                                        rust-memmap2-0.9.7
                                        rust-memoffset-0.9.1
                                        rust-miette-7.6.0
                                        rust-miette-derive-7.6.0
                                        rust-mimalloc-0.1.47
                                        rust-mime-0.3.17
                                        rust-mime-guess-2.0.5
                                        rust-minimal-lexical-0.2.1
                                        rust-miniz-oxide-0.8.9
                                        rust-mio-1.0.4
                                        rust-miow-0.6.1
                                        rust-munge-0.4.5
                                        rust-munge-macro-0.4.5
                                        rust-nanoid-0.4.0
                                        rust-nix-0.30.1
                                        rust-nom-7.1.3
                                        rust-normalize-line-endings-0.3.0
                                        rust-nu-ansi-term-0.50.1
                                        rust-num-0.4.3
                                        rust-num-bigint-0.4.6
                                        rust-num-complex-0.4.6
                                        rust-num-integer-0.1.46
                                        rust-num-iter-0.1.45
                                        rust-num-rational-0.4.2
                                        rust-num-traits-0.2.19
                                        rust-num-cpus-1.17.0
                                        rust-object-0.36.7
                                        rust-once-cell-1.21.3
                                        rust-once-cell-polyfill-1.70.1
                                        rust-oorandom-11.1.5
                                        rust-open-5.3.2
                                        rust-openssl-probe-0.1.6
                                        rust-option-ext-0.2.0
                                        rust-ordered-multimap-0.7.3
                                        rust-ordered-stream-0.2.0
                                        rust-os-str-bytes-6.6.1
                                        rust-owo-colors-4.2.3
                                        rust-parking-2.2.1
                                        rust-parking-lot-0.12.4
                                        rust-parking-lot-core-0.9.11
                                        rust-paste-1.0.15
                                        rust-path-slash-0.2.1
                                        rust-pathdiff-0.2.3
                                        rust-percent-encoding-2.3.2
                                        rust-pest-2.8.1
                                        rust-pest-derive-2.8.1
                                        rust-pest-generator-2.8.1
                                        rust-pest-meta-2.8.1
                                        rust-petgraph-0.8.3
                                        rust-pico-args-0.5.0
                                        rust-pin-project-1.1.10
                                        rust-pin-project-internal-1.1.10
                                        rust-pin-project-lite-0.2.16
                                        rust-pin-utils-0.1.0
                                        rust-pkg-config-0.3.32
                                        rust-plain-0.2.3
                                        rust-png-0.17.16
                                        rust-poloto-19.1.2
                                        rust-portable-atomic-1.11.1
                                        rust-portable-atomic-util-0.2.4
                                        rust-potential-utf-0.1.2
                                        rust-ppv-lite86-0.2.21
                                        rust-predicates-3.1.3
                                        rust-predicates-core-1.0.9
                                        rust-predicates-tree-1.0.12
                                        rust-pretty-assertions-1.4.1
                                        rust-prettyplease-0.2.37
                                        rust-priority-queue-2.5.0
                                        rust-proc-macro-crate-3.3.0
                                        rust-proc-macro2-1.0.101
                                        rust-procfs-0.17.0
                                        rust-procfs-core-0.17.0
                                        rust-ptr-meta-0.3.0
                                        rust-ptr-meta-derive-0.3.0
                                        rust-pubgrub-0.3.0.d8efd77
                                        rust-quick-xml-0.38.3
                                        rust-quinn-0.11.8
                                        rust-quinn-proto-0.11.12
                                        rust-quinn-udp-0.5.13
                                        rust-quote-1.0.41
                                        rust-quoted-printable-0.5.1
                                        rust-r-efi-5.3.0
                                        rust-rancor-0.1.0
                                        rust-rand-0.8.5
                                        rust-rand-0.9.2
                                        rust-rand-chacha-0.3.1
                                        rust-rand-chacha-0.9.0
                                        rust-rand-core-0.6.4
                                        rust-rand-core-0.9.3
                                        rust-rayon-1.10.0
                                        rust-rayon-core-1.12.1
                                        rust-rctree-0.5.0
                                        rust-redox-syscall-0.5.15
                                        rust-redox-users-0.5.0
                                        rust-ref-cast-1.0.25
                                        rust-ref-cast-impl-1.0.25
                                        rust-reflink-copy-0.1.28
                                        rust-regex-1.11.2
                                        rust-regex-automata-0.4.12
                                        rust-regex-syntax-0.8.5
                                        rust-rend-0.5.2
                                        rust-reqsign-0.18.0
                                        rust-reqsign-aws-v4-2.0.0
                                        rust-reqsign-command-execute-tokio-2.0.0
                                        rust-reqsign-core-2.0.0
                                        rust-reqsign-file-read-tokio-2.0.0
                                        rust-reqsign-http-send-reqwest-2.0.0
                                        rust-reqwest-0.12.22
                                        rust-reqwest-middleware-0.4.2.7650ed7
                                        rust-reqwest-retry-0.7.0.7650ed7
                                        rust-resvg-0.29.0
                                        rust-retry-policies-0.4.0
                                        rust-rgb-0.8.52
                                        rust-ring-0.17.14
                                        rust-rkyv-0.8.12
                                        rust-rkyv-derive-0.8.12
                                        rust-rmp-0.8.14
                                        rust-rmp-serde-1.3.0
                                        rust-rosvgtree-0.1.0
                                        rust-roxmltree-0.18.1
                                        rust-roxmltree-0.20.0
                                        rust-rust-ini-0.21.3
                                        rust-rust-netrc-0.1.2
                                        rust-rustc-demangle-0.1.25
                                        rust-rustc-hash-2.1.1
                                        rust-rustix-0.38.44
                                        rust-rustix-1.0.8
                                        rust-rustls-0.23.29
                                        rust-rustls-native-certs-0.8.1
                                        rust-rustls-pki-types-1.12.0
                                        rust-rustls-webpki-0.103.4
                                        rust-rustversion-1.0.21
                                        rust-rustybuzz-0.7.0
                                        rust-ryu-1.0.20
                                        rust-same-file-1.0.6
                                        rust-schannel-0.1.27
                                        rust-schemars-1.0.4
                                        rust-schemars-derive-1.0.4
                                        rust-scopeguard-1.2.0
                                        rust-scroll-0.13.0
                                        rust-scroll-derive-0.13.0
                                        rust-seahash-4.1.0
                                        rust-secrecy-0.10.3
                                        rust-secret-service-5.0.0
                                        rust-security-framework-3.2.0
                                        rust-security-framework-sys-2.14.0
                                        rust-self-replace-1.5.0
                                        rust-semver-1.0.26
                                        rust-serde-1.0.228
                                        rust-serde-untagged-0.1.9
                                        rust-serde-core-1.0.228
                                        rust-serde-derive-1.0.228
                                        rust-serde-derive-internals-0.29.1
                                        rust-serde-json-1.0.145
                                        rust-serde-repr-0.1.20
                                        rust-serde-spanned-1.0.0
                                        rust-serde-urlencoded-0.7.1
                                        rust-serde-yaml-0.9.34+deprecated
                                        rust-sha1-0.10.6
                                        rust-sha2-0.10.9
                                        rust-sharded-slab-0.1.7
                                        rust-shell-escape-0.1.5
                                        rust-shellexpand-3.1.1
                                        rust-shlex-1.3.0
                                        rust-signal-hook-registry-1.4.5
                                        rust-simd-adler32-0.3.7
                                        rust-simdutf8-0.1.5
                                        rust-similar-2.7.0
                                        rust-simplecss-0.2.2
                                        rust-siphasher-0.3.11
                                        rust-slab-0.4.11
                                        rust-smallvec-1.15.1
                                        rust-smawk-0.3.2
                                        rust-socket2-0.5.10
                                        rust-socket2-0.6.0
                                        rust-spdx-0.10.9
                                        rust-stable-deref-trait-1.2.0
                                        rust-static-assertions-1.1.0
                                        rust-statrs-0.18.0
                                        rust-strict-num-0.1.1
                                        rust-strsim-0.11.1
                                        rust-subtle-2.6.1
                                        rust-supports-color-3.0.2
                                        rust-supports-hyperlinks-3.1.0
                                        rust-supports-unicode-3.0.0
                                        rust-svg-0.18.0
                                        rust-svgfilters-0.4.0
                                        rust-svgtypes-0.9.0
                                        rust-svgtypes-0.10.0
                                        rust-syn-2.0.106
                                        rust-sync-wrapper-1.0.2
                                        rust-synstructure-0.13.2
                                        rust-sys-info-0.9.1
                                        rust-system-configuration-0.6.1
                                        rust-system-configuration-sys-0.6.0
                                        rust-tagu-0.1.6
                                        rust-tar-0.4.44
                                        rust-target-lexicon-0.13.3
                                        rust-temp-env-0.3.6
                                        rust-tempfile-3.20.0
                                        rust-terminal-size-0.4.2
                                        rust-termtree-0.5.1
                                        rust-test-case-3.3.1
                                        rust-test-case-core-3.3.1
                                        rust-test-case-macros-3.3.1
                                        rust-test-log-0.2.18
                                        rust-test-log-macros-0.2.18
                                        rust-textwrap-0.16.2
                                        rust-thiserror-1.0.69
                                        rust-thiserror-2.0.17
                                        rust-thiserror-impl-1.0.69
                                        rust-thiserror-impl-2.0.17
                                        rust-thread-local-1.1.9
                                        rust-tikv-jemalloc-sys-0.6.0+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
                                        rust-tikv-jemallocator-0.6.0
                                        rust-tiny-keccak-2.0.2
                                        rust-tiny-skia-0.8.4
                                        rust-tiny-skia-path-0.8.4
                                        rust-tinystr-0.8.1
                                        rust-tinytemplate-1.2.1
                                        rust-tinyvec-1.9.0
                                        rust-tinyvec-macros-0.1.1
                                        rust-tl-0.7.8.6e25b2e
                                        rust-tokio-1.47.1
                                        rust-tokio-macros-2.5.0
                                        rust-tokio-rustls-0.26.2
                                        rust-tokio-stream-0.1.17
                                        rust-tokio-util-0.7.15
                                        rust-toml-0.9.5
                                        rust-toml-datetime-0.6.11
                                        rust-toml-datetime-0.7.0
                                        rust-toml-edit-0.22.27
                                        rust-toml-edit-0.23.4
                                        rust-toml-parser-1.0.2
                                        rust-toml-writer-1.0.2
                                        rust-tower-0.5.2
                                        rust-tower-http-0.6.6
                                        rust-tower-layer-0.3.3
                                        rust-tower-service-0.3.3
                                        rust-tracing-0.1.41
                                        rust-tracing-attributes-0.1.30
                                        rust-tracing-core-0.1.34
                                        rust-tracing-durations-export-0.3.1
                                        rust-tracing-log-0.2.0
                                        rust-tracing-serde-0.2.0
                                        rust-tracing-subscriber-0.3.20
                                        rust-tracing-test-0.2.5
                                        rust-tracing-test-macro-0.2.5
                                        rust-tracing-tree-0.4.0
                                        rust-try-lock-0.2.5
                                        rust-ttf-parser-0.18.1
                                        rust-typeid-1.0.3
                                        rust-typenum-1.18.0
                                        rust-ucd-trie-0.1.7
                                        rust-uds-windows-1.1.0
                                        rust-unicase-2.8.1
                                        rust-unicode-bidi-0.3.18
                                        rust-unicode-bidi-mirroring-0.1.0
                                        rust-unicode-ccc-0.1.2
                                        rust-unicode-general-category-0.6.0
                                        rust-unicode-id-0.3.5
                                        rust-unicode-ident-1.0.18
                                        rust-unicode-linebreak-0.1.5
                                        rust-unicode-script-0.5.7
                                        rust-unicode-vo-0.1.0
                                        rust-unicode-width-0.1.14
                                        rust-unicode-width-0.2.1
                                        rust-unit-prefix-0.5.1
                                        rust-unsafe-libyaml-0.2.11
                                        rust-unscanny-0.1.0
                                        rust-untrusted-0.9.0
                                        rust-url-2.5.7
                                        rust-usvg-0.29.0
                                        rust-usvg-text-layout-0.29.0
                                        rust-utf8-width-0.1.7
                                        rust-utf8-iter-1.0.4
                                        rust-utf8parse-0.2.2
                                        rust-uuid-1.17.0
                                        rust-valuable-0.1.1
                                        rust-version-ranges-0.1.1.d8efd77
                                        rust-version-check-0.9.5
                                        rust-wait-timeout-0.2.1
                                        rust-walkdir-2.5.0
                                        rust-want-0.3.1
                                        rust-wasi-0.11.1+wasi-snapshot-preview1
                                        rust-wasi-0.14.2+wasi-0.2.4
                                        rust-wasite-0.1.0
                                        rust-wasm-bindgen-0.2.100
                                        rust-wasm-bindgen-backend-0.2.100
                                        rust-wasm-bindgen-futures-0.4.50
                                        rust-wasm-bindgen-macro-0.2.100
                                        rust-wasm-bindgen-macro-support-0.2.100
                                        rust-wasm-bindgen-shared-0.2.100
                                        rust-wasm-streams-0.4.2
                                        rust-wasmtimer-0.4.2
                                        rust-web-sys-0.3.77
                                        rust-web-time-1.1.0
                                        rust-webpki-roots-1.0.2
                                        rust-weezl-0.1.10
                                        rust-which-8.0.0
                                        rust-whoami-1.6.1
                                        rust-widestring-1.2.0
                                        rust-winapi-0.3.9
                                        rust-winapi-i686-pc-windows-gnu-0.4.0
                                        rust-winapi-util-0.1.9
                                        rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                        rust-windows-0.59.0
                                        rust-windows-0.61.3
                                        rust-windows-collections-0.2.0
                                        rust-windows-core-0.59.0
                                        rust-windows-core-0.61.2
                                        rust-windows-future-0.2.1
                                        rust-windows-implement-0.59.0
                                        rust-windows-implement-0.60.0
                                        rust-windows-interface-0.59.1
                                        rust-windows-link-0.1.3
                                        rust-windows-link-0.2.0
                                        rust-windows-numerics-0.2.0
                                        rust-windows-registry-0.5.3
                                        rust-windows-result-0.3.4
                                        rust-windows-strings-0.3.1
                                        rust-windows-strings-0.4.2
                                        rust-windows-sys-0.52.0
                                        rust-windows-sys-0.59.0
                                        rust-windows-sys-0.60.2
                                        rust-windows-sys-0.61.0
                                        rust-windows-targets-0.52.6
                                        rust-windows-targets-0.53.2
                                        rust-windows-threading-0.1.0
                                        rust-windows-aarch64-gnullvm-0.52.6
                                        rust-windows-aarch64-gnullvm-0.53.0
                                        rust-windows-aarch64-msvc-0.52.6
                                        rust-windows-aarch64-msvc-0.53.0
                                        rust-windows-i686-gnu-0.52.6
                                        rust-windows-i686-gnu-0.53.0
                                        rust-windows-i686-gnullvm-0.52.6
                                        rust-windows-i686-gnullvm-0.53.0
                                        rust-windows-i686-msvc-0.52.6
                                        rust-windows-i686-msvc-0.53.0
                                        rust-windows-x86-64-gnu-0.52.6
                                        rust-windows-x86-64-gnu-0.53.0
                                        rust-windows-x86-64-gnullvm-0.52.6
                                        rust-windows-x86-64-gnullvm-0.53.0
                                        rust-windows-x86-64-msvc-0.52.6
                                        rust-windows-x86-64-msvc-0.53.0
                                        rust-winnow-0.7.12
                                        rust-winsafe-0.0.19
                                        rust-wiremock-0.6.5
                                        rust-wit-bindgen-rt-0.39.0
                                        rust-wmi-0.16.0
                                        rust-writeable-0.6.1
                                        rust-xattr-1.5.1
                                        rust-xmlparser-0.13.6
                                        rust-xz2-0.1.7
                                        rust-yansi-1.0.1
                                        rust-yoke-0.8.0
                                        rust-yoke-derive-0.8.0
                                        rust-zbus-5.8.0
                                        rust-zbus-macros-5.8.0
                                        rust-zbus-names-4.2.0
                                        rust-zerocopy-0.8.26
                                        rust-zerocopy-derive-0.8.26
                                        rust-zerofrom-0.1.6
                                        rust-zerofrom-derive-0.1.6
                                        rust-zeroize-1.8.1
                                        rust-zerotrie-0.2.2
                                        rust-zerovec-0.11.2
                                        rust-zerovec-derive-0.11.1
                                        rust-zip-2.4.2
                                        rust-zlib-rs-0.5.1
                                        rust-zopfli-0.8.2
                                        rust-zstd-0.13.3
                                        rust-zstd-safe-7.2.4
                                        rust-zstd-sys-2.0.15+zstd.1.5.7
                                        rust-zvariant-5.6.0
                                        rust-zvariant-derive-5.6.0
                                        rust-zvariant-utils-3.2.0))
                     (television =>
                                 (list rust-addr2line-0.25.1
                                  rust-adler2-2.0.1
                                  rust-aho-corasick-1.1.4
                                  rust-alloca-0.4.0
                                  rust-allocator-api2-0.2.21
                                  rust-android-system-properties-0.1.5
                                  rust-anes-0.1.6
                                  rust-ansi-to-tui-8.0.1
                                  rust-anstream-0.6.21
                                  rust-anstyle-1.0.13
                                  rust-anstyle-parse-0.2.7
                                  rust-anstyle-query-1.1.5
                                  rust-anstyle-wincon-3.0.11
                                  rust-anyhow-1.0.100
                                  rust-arrayvec-0.7.6
                                  rust-atomic-0.6.1
                                  rust-autocfg-1.5.0
                                  rust-backtrace-0.3.76
                                  rust-base64-0.22.1
                                  rust-better-panic-0.3.0
                                  rust-bit-set-0.5.3
                                  rust-bit-vec-0.6.3
                                  rust-bitflags-1.3.2
                                  rust-bitflags-2.10.0
                                  rust-block-buffer-0.10.4
                                  rust-block2-0.6.2
                                  rust-bumpalo-3.19.0
                                  rust-bytemuck-1.24.0
                                  rust-bytes-1.11.1
                                  rust-cast-0.3.0
                                  rust-castaway-0.2.4
                                  rust-cc-1.2.48
                                  rust-cfg-if-1.0.4
                                  rust-cfg-aliases-0.1.1
                                  rust-cfg-aliases-0.2.1
                                  rust-chrono-0.4.42
                                  rust-ciborium-0.2.2
                                  rust-ciborium-io-0.2.2
                                  rust-ciborium-ll-0.2.2
                                  rust-clap-4.5.53
                                  rust-clap-builder-4.5.53
                                  rust-clap-complete-4.5.61
                                  rust-clap-derive-4.5.49
                                  rust-clap-lex-0.7.6
                                  rust-clap-mangen-0.2.31
                                  rust-clipboard-win-5.4.1
                                  rust-colorchoice-1.0.4
                                  rust-colored-3.0.0
                                  rust-compact-str-0.9.0
                                  rust-console-0.15.11
                                  rust-convert-case-0.10.0
                                  rust-core-foundation-sys-0.8.7
                                  rust-cpufeatures-0.2.17
                                  rust-crc32fast-1.5.0
                                  rust-criterion-0.8.1
                                  rust-criterion-plot-0.8.1
                                  rust-crossbeam-deque-0.8.6
                                  rust-crossbeam-epoch-0.9.18
                                  rust-crossbeam-utils-0.8.21
                                  rust-crossterm-0.28.1
                                  rust-crossterm-0.29.0
                                  rust-crossterm-winapi-0.9.1
                                  rust-crunchy-0.2.4
                                  rust-crypto-common-0.1.7
                                  rust-csscolorparser-0.6.2
                                  rust-darling-0.20.11
                                  rust-darling-0.21.3
                                  rust-darling-core-0.20.11
                                  rust-darling-core-0.21.3
                                  rust-darling-macro-0.20.11
                                  rust-darling-macro-0.21.3
                                  rust-dashmap-6.1.0
                                  rust-deltae-0.3.2
                                  rust-deranged-0.5.5
                                  rust-derive-more-2.1.1
                                  rust-derive-more-impl-2.1.1
                                  rust-devicons-0.6.12
                                  rust-digest-0.10.7
                                  rust-directories-6.0.0
                                  rust-dirs-sys-0.5.0
                                  rust-dispatch2-0.3.0
                                  rust-document-features-0.2.12
                                  rust-downcast-rs-1.2.1
                                  rust-dyn-clone-1.0.20
                                  rust-either-1.15.0
                                  rust-encode-unicode-1.0.0
                                  rust-env-home-0.1.0
                                  rust-equivalent-1.0.2
                                  rust-errno-0.3.14
                                  rust-error-code-3.3.2
                                  rust-euclid-0.22.11
                                  rust-fancy-regex-0.11.0
                                  rust-fast-strip-ansi-0.11.0
                                  rust-fast-strip-ansi-0.13.1
                                  rust-fastrand-2.3.0
                                  rust-filedescriptor-0.8.3
                                  rust-find-msvc-tools-0.1.5
                                  rust-finl-unicode-1.4.0
                                  rust-fixedbitset-0.4.2
                                  rust-flate2-1.1.5
                                  rust-fnv-1.0.7
                                  rust-foldhash-0.2.0
                                  rust-generic-array-0.14.7
                                  rust-getrandom-0.2.16
                                  rust-getrandom-0.3.4
                                  rust-gimli-0.32.3
                                  rust-half-2.7.1
                                  rust-hashbrown-0.12.3
                                  rust-hashbrown-0.14.5
                                  rust-hashbrown-0.16.1
                                  rust-heck-0.5.0
                                  rust-hex-0.4.3
                                  rust-http-1.4.0
                                  rust-httparse-1.10.1
                                  rust-human-panic-2.0.4
                                  rust-iana-time-zone-0.1.64
                                  rust-iana-time-zone-haiku-0.1.2
                                  rust-ident-case-1.0.1
                                  rust-indexmap-1.9.3
                                  rust-indexmap-2.12.1
                                  rust-indoc-2.0.7
                                  rust-instability-0.3.9
                                  rust-is-terminal-polyfill-1.70.2
                                  rust-itertools-0.13.0
                                  rust-itertools-0.14.0
                                  rust-itoa-1.0.15
                                  rust-js-sys-0.3.83
                                  rust-kasuari-0.4.11
                                  rust-lab-0.11.0
                                  rust-lazy-regex-3.4.2
                                  rust-lazy-regex-proc-macros-3.4.2
                                  rust-lazy-static-1.5.0
                                  rust-libc-0.2.177
                                  rust-libredox-0.1.10
                                  rust-line-clipping-0.3.5
                                  rust-linux-raw-sys-0.4.15
                                  rust-linux-raw-sys-0.11.0
                                  rust-litrs-1.0.0
                                  rust-lock-api-0.4.14
                                  rust-log-0.4.28
                                  rust-lru-0.16.2
                                  rust-mac-address-1.1.8
                                  rust-matchers-0.2.0
                                  rust-memchr-2.8.0
                                  rust-memmem-0.1.1
                                  rust-memoffset-0.9.1
                                  rust-minimal-lexical-0.2.1
                                  rust-miniz-oxide-0.8.9
                                  rust-mio-1.1.0
                                  rust-nix-0.28.0
                                  rust-nix-0.29.0
                                  rust-nix-0.30.1
                                  rust-nom-7.1.3
                                  rust-nom-8.0.0
                                  rust-nu-ansi-term-0.50.3
                                  rust-num-conv-0.2.0
                                  rust-num-derive-0.4.2
                                  rust-num-traits-0.2.19
                                  rust-num-threads-0.1.7
                                  rust-numtoa-0.2.4
                                  rust-objc2-0.6.3
                                  rust-objc2-cloud-kit-0.3.2
                                  rust-objc2-core-data-0.3.2
                                  rust-objc2-core-foundation-0.3.2
                                  rust-objc2-core-graphics-0.3.2
                                  rust-objc2-core-image-0.3.2
                                  rust-objc2-core-location-0.3.2
                                  rust-objc2-core-text-0.3.2
                                  rust-objc2-encode-4.1.0
                                  rust-objc2-foundation-0.3.2
                                  rust-objc2-io-surface-0.3.2
                                  rust-objc2-quartz-core-0.3.2
                                  rust-objc2-ui-kit-0.3.2
                                  rust-objc2-user-notifications-0.3.2
                                  rust-object-0.37.3
                                  rust-once-cell-1.21.3
                                  rust-once-cell-polyfill-1.70.2
                                  rust-oorandom-11.1.5
                                  rust-option-ext-0.2.0
                                  rust-ordered-float-4.6.0
                                  rust-os-info-3.13.0
                                  rust-page-size-0.6.0
                                  rust-parking-lot-0.12.5
                                  rust-parking-lot-core-0.9.12
                                  rust-percent-encoding-2.3.2
                                  rust-pest-2.8.4
                                  rust-pest-derive-2.8.4
                                  rust-pest-generator-2.8.4
                                  rust-pest-meta-2.8.4
                                  rust-phf-0.11.3
                                  rust-phf-codegen-0.11.3
                                  rust-phf-generator-0.11.3
                                  rust-phf-macros-0.11.3
                                  rust-phf-shared-0.11.3
                                  rust-pin-project-lite-0.2.16
                                  rust-plotters-0.3.7
                                  rust-plotters-backend-0.3.7
                                  rust-plotters-svg-0.3.7
                                  rust-portable-atomic-1.13.0
                                  rust-portable-pty-0.9.0
                                  rust-powerfmt-0.2.0
                                  rust-proc-macro2-1.0.103
                                  rust-quote-1.0.42
                                  rust-r-efi-5.3.0
                                  rust-rand-0.8.5
                                  rust-rand-core-0.6.4
                                  rust-ratatui-0.30.0
                                  rust-ratatui-core-0.1.0
                                  rust-ratatui-crossterm-0.1.0
                                  rust-ratatui-macros-0.7.0
                                  rust-ratatui-termion-0.1.0
                                  rust-ratatui-termwiz-0.1.0
                                  rust-ratatui-widgets-0.3.0
                                  rust-rayon-1.11.0
                                  rust-rayon-core-1.13.0
                                  rust-redox-syscall-0.5.18
                                  rust-redox-users-0.5.2
                                  rust-ref-cast-1.0.25
                                  rust-ref-cast-impl-1.0.25
                                  rust-regex-1.12.2
                                  rust-regex-automata-0.4.13
                                  rust-regex-lite-0.1.8
                                  rust-regex-syntax-0.8.8
                                  rust-ring-0.17.14
                                  rust-roff-0.2.2
                                  rust-rustc-demangle-0.1.26
                                  rust-rustc-hash-2.1.1
                                  rust-rustc-version-0.4.1
                                  rust-rustix-0.38.44
                                  rust-rustix-1.1.2
                                  rust-rustls-0.23.35
                                  rust-rustls-pki-types-1.13.1
                                  rust-rustls-webpki-0.103.8
                                  rust-rustversion-1.0.22
                                  rust-ryu-1.0.20
                                  rust-same-file-1.0.6
                                  rust-schemars-0.9.0
                                  rust-schemars-1.1.0
                                  rust-scopeguard-1.2.0
                                  rust-semver-1.0.27
                                  rust-serde-1.0.228
                                  rust-serde-core-1.0.228
                                  rust-serde-derive-1.0.228
                                  rust-serde-json-1.0.145
                                  rust-serde-spanned-1.0.3
                                  rust-serde-with-3.16.1
                                  rust-serde-with-macros-3.16.1
                                  rust-serial2-0.2.33
                                  rust-sha2-0.10.9
                                  rust-sharded-slab-0.1.7
                                  rust-shared-library-0.1.9
                                  rust-shell-words-1.1.0
                                  rust-shlex-1.3.0
                                  rust-signal-hook-0.3.18
                                  rust-signal-hook-0.4.1
                                  rust-signal-hook-mio-0.2.5
                                  rust-signal-hook-registry-1.4.7
                                  rust-simd-adler32-0.3.7
                                  rust-simdutf8-0.1.5
                                  rust-siphasher-1.0.1
                                  rust-smallvec-1.15.1
                                  rust-socket2-0.6.1
                                  rust-static-assertions-1.1.0
                                  rust-string-pipeline-0.13.0
                                  rust-strsim-0.11.1
                                  rust-strum-0.27.2
                                  rust-strum-macros-0.27.2
                                  rust-subtle-2.6.1
                                  rust-syn-1.0.109
                                  rust-syn-2.0.111
                                  rust-television-nucleo-0.5.0
                                  rust-television-nucleo-matcher-0.3.1
                                  rust-tempfile-3.23.0
                                  rust-terminfo-0.9.0
                                  rust-termion-4.0.6
                                  rust-termios-0.3.3
                                  rust-termwiz-0.23.3
                                  rust-thiserror-1.0.69
                                  rust-thiserror-2.0.17
                                  rust-thiserror-impl-1.0.69
                                  rust-thiserror-impl-2.0.17
                                  rust-thread-local-1.1.9
                                  rust-time-0.3.47
                                  rust-time-core-0.1.8
                                  rust-time-macros-0.2.27
                                  rust-tinytemplate-1.2.1
                                  rust-tokio-1.48.0
                                  rust-tokio-macros-2.6.0
                                  rust-toml-0.9.8
                                  rust-toml-datetime-0.7.3
                                  rust-toml-parser-1.0.6+spec-1.1.0
                                  rust-toml-writer-1.0.4
                                  rust-tracing-0.1.43
                                  rust-tracing-attributes-0.1.31
                                  rust-tracing-core-0.1.35
                                  rust-tracing-log-0.2.0
                                  rust-tracing-subscriber-0.3.22
                                  rust-typenum-1.19.0
                                  rust-ucd-trie-0.1.7
                                  rust-unicode-ident-1.0.22
                                  rust-unicode-segmentation-1.12.0
                                  rust-unicode-truncate-2.0.0
                                  rust-unicode-width-0.2.2
                                  rust-untrusted-0.9.0
                                  rust-ureq-3.1.4
                                  rust-ureq-proto-0.5.3
                                  rust-utf-8-0.7.6
                                  rust-utf8parse-0.2.2
                                  rust-uuid-1.18.1
                                  rust-valuable-0.1.1
                                  rust-version-check-0.9.5
                                  rust-vt-push-parser-0.11.0
                                  rust-vt-push-parser-0.13.1
                                  rust-vt100-0.16.2
                                  rust-vte-0.15.0
                                  rust-vtparse-0.6.2
                                  rust-walkdir-2.5.0
                                  rust-wasi-0.11.1+wasi-snapshot-preview1
                                  rust-wasip2-1.0.1+wasi-0.2.4
                                  rust-wasm-bindgen-0.2.106
                                  rust-wasm-bindgen-macro-0.2.106
                                  rust-wasm-bindgen-macro-support-0.2.106
                                  rust-wasm-bindgen-shared-0.2.106
                                  rust-web-sys-0.3.83
                                  rust-webpki-roots-1.0.4
                                  rust-wezterm-bidi-0.2.3
                                  rust-wezterm-blob-leases-0.1.1
                                  rust-wezterm-color-types-0.3.0
                                  rust-wezterm-dynamic-0.2.1
                                  rust-wezterm-dynamic-derive-0.1.1
                                  rust-wezterm-input-types-0.1.0
                                  rust-which-8.0.0
                                  rust-winapi-0.3.9
                                  rust-winapi-i686-pc-windows-gnu-0.4.0
                                  rust-winapi-util-0.1.11
                                  rust-winapi-x86-64-pc-windows-gnu-0.4.0
                                  rust-windows-core-0.62.2
                                  rust-windows-implement-0.60.2
                                  rust-windows-interface-0.59.3
                                  rust-windows-link-0.2.1
                                  rust-windows-result-0.4.1
                                  rust-windows-strings-0.5.1
                                  rust-windows-sys-0.52.0
                                  rust-windows-sys-0.59.0
                                  rust-windows-sys-0.60.2
                                  rust-windows-sys-0.61.2
                                  rust-windows-targets-0.52.6
                                  rust-windows-targets-0.53.5
                                  rust-windows-aarch64-gnullvm-0.52.6
                                  rust-windows-aarch64-gnullvm-0.53.1
                                  rust-windows-aarch64-msvc-0.52.6
                                  rust-windows-aarch64-msvc-0.53.1
                                  rust-windows-i686-gnu-0.52.6
                                  rust-windows-i686-gnu-0.53.1
                                  rust-windows-i686-gnullvm-0.52.6
                                  rust-windows-i686-gnullvm-0.53.1
                                  rust-windows-i686-msvc-0.52.6
                                  rust-windows-i686-msvc-0.53.1
                                  rust-windows-x86-64-gnu-0.52.6
                                  rust-windows-x86-64-gnu-0.53.1
                                  rust-windows-x86-64-gnullvm-0.52.6
                                  rust-windows-x86-64-gnullvm-0.53.1
                                  rust-windows-x86-64-msvc-0.52.6
                                  rust-windows-x86-64-msvc-0.53.1
                                  rust-winnow-0.7.14
                                  rust-winreg-0.10.1
                                  rust-winsafe-0.0.19
                                  rust-wit-bindgen-0.46.0
                                  rust-zerocopy-0.8.30
                                  rust-zerocopy-derive-0.8.30
                                  rust-zeroize-1.8.2))
                     (wayfreeze =>
                                (list rust-aho-corasick-1.1.4
                                      rust-anstream-0.6.21
                                      rust-anstyle-1.0.13
                                      rust-anstyle-parse-0.2.7
                                      rust-anstyle-query-1.1.5
                                      rust-anstyle-wincon-3.0.11
                                      rust-argparse-0.2.2
                                      rust-bitflags-2.10.0
                                      rust-cc-1.2.53
                                      rust-cfg-if-1.0.4
                                      rust-clap-4.5.54
                                      rust-clap-builder-4.5.54
                                      rust-clap-derive-4.5.49
                                      rust-clap-lex-0.7.7
                                      rust-colorchoice-1.0.4
                                      rust-downcast-rs-1.2.1
                                      rust-env-filter-0.1.4
                                      rust-env-logger-0.11.8
                                      rust-errno-0.3.14
                                      rust-fastrand-2.3.0
                                      rust-find-msvc-tools-0.1.8
                                      rust-getrandom-0.3.4
                                      rust-heck-0.5.0
                                      rust-is-terminal-polyfill-1.70.2
                                      rust-jiff-0.2.18
                                      rust-jiff-static-0.2.18
                                      rust-libc-0.2.180
                                      rust-linux-raw-sys-0.11.0
                                      rust-log-0.4.29
                                      rust-memchr-2.7.6
                                      rust-memmap2-0.8.0
                                      rust-once-cell-1.21.3
                                      rust-once-cell-polyfill-1.70.2
                                      rust-pkg-config-0.3.32
                                      rust-portable-atomic-1.13.0
                                      rust-portable-atomic-util-0.2.4
                                      rust-proc-macro2-1.0.105
                                      rust-quick-xml-0.38.4
                                      rust-quote-1.0.43
                                      rust-r-efi-5.3.0
                                      rust-regex-1.12.2
                                      rust-regex-automata-0.4.13
                                      rust-regex-syntax-0.8.8
                                      rust-rustix-1.1.3
                                      rust-serde-core-1.0.228
                                      rust-serde-derive-1.0.228
                                      rust-shlex-1.3.0
                                      rust-smallvec-1.15.1
                                      rust-strsim-0.11.1
                                      rust-syn-2.0.114
                                      rust-tempfile-3.24.0
                                      rust-unicode-ident-1.0.22
                                      rust-utf8parse-0.2.2
                                      rust-wasip2-1.0.2+wasi-0.2.9
                                      rust-wayland-backend-0.3.12
                                      rust-wayland-client-0.31.12
                                      rust-wayland-protocols-0.31.2
                                      rust-wayland-protocols-wlr-0.2.0
                                      rust-wayland-scanner-0.31.8
                                      rust-wayland-server-0.31.11
                                      rust-wayland-sys-0.31.8
                                      rust-windows-link-0.2.1
                                      rust-windows-sys-0.61.2
                                      rust-wit-bindgen-0.51.0
                                      rust-xkbcommon-0.7.0
                                      rust-xkeysym-0.2.1))
                     (yazi =>
                           (list rust-addr2line-0.25.1
                            rust-adler2-2.0.1
                            rust-aead-0.5.2
                            rust-aes-0.8.4
                            rust-aes-gcm-0.10.3
                            rust-aho-corasick-1.1.4
                            rust-aligned-0.4.3
                            rust-aligned-vec-0.6.4
                            rust-allocator-api2-0.2.21
                            rust-android-system-properties-0.1.5
                            rust-ansi-to-tui-8.0.1
                            rust-anstream-0.6.21
                            rust-anstyle-1.0.13
                            rust-anstyle-parse-0.2.7
                            rust-anstyle-query-1.1.5
                            rust-anstyle-wincon-3.0.11
                            rust-anyhow-1.0.102
                            rust-arbitrary-1.4.2
                            rust-arc-swap-1.8.2
                            rust-arg-enum-proc-macro-0.3.4
                            rust-argon2-0.5.3
                            rust-arrayvec-0.7.6
                            rust-as-slice-0.2.1
                            rust-async-priority-channel-0.2.0
                            rust-atomic-0.6.1
                            rust-autocfg-1.5.0
                            rust-av-scenechange-0.14.1
                            rust-av1-grain-0.2.5
                            rust-avif-serialize-0.8.8
                            rust-backtrace-0.3.76
                            rust-base16ct-0.2.0
                            rust-base16ct-1.0.0
                            rust-base64-0.22.1
                            rust-base64ct-1.8.3
                            rust-bcrypt-pbkdf-0.10.0
                            rust-better-panic-0.3.0
                            rust-bincode-1.3.3
                            rust-bit-set-0.5.3
                            rust-bit-vec-0.6.3
                            rust-bit-field-0.10.3
                            rust-bitflags-1.3.2
                            rust-bitflags-2.11.0
                            rust-bitstream-io-4.9.0
                            rust-bitvec-1.0.1
                            rust-blake2-0.10.6
                            rust-block-buffer-0.10.4
                            rust-block-buffer-0.12.0
                            rust-block-padding-0.3.3
                            rust-blowfish-0.9.1
                            rust-bstr-1.12.1
                            rust-built-0.8.0
                            rust-bumpalo-3.20.2
                            rust-by-address-1.2.1
                            rust-bytemuck-1.25.0
                            rust-bytemuck-derive-1.10.2
                            rust-byteorder-1.5.0
                            rust-byteorder-lite-0.1.0
                            rust-bytes-1.11.1
                            rust-castaway-0.2.4
                            rust-cbc-0.1.2
                            rust-cc-1.2.56
                            rust-cfg-if-1.0.4
                            rust-cfg-aliases-0.2.1
                            rust-chacha20-0.9.1
                            rust-chrono-0.4.44
                            rust-cipher-0.4.4
                            rust-clap-4.5.60
                            rust-clap-builder-4.5.60
                            rust-clap-complete-4.5.66
                            rust-clap-complete-fig-4.5.2
                            rust-clap-complete-nushell-4.5.10
                            rust-clap-derive-4.5.55
                            rust-clap-lex-1.0.0
                            rust-clipboard-win-5.4.1
                            rust-cmov-0.5.0-pre.0
                            rust-color-quant-1.1.0
                            rust-colorchoice-1.0.4
                            rust-compact-str-0.9.0
                            rust-concurrent-queue-2.5.0
                            rust-console-0.15.11
                            rust-const-oid-0.9.6
                            rust-const-oid-0.10.2
                            rust-convert-case-0.10.0
                            rust-core-foundation-sys-0.8.7
                            rust-core-models-0.0.4
                            rust-core2-0.4.0
                            rust-cpufeatures-0.2.17
                            rust-crc32fast-1.5.0
                            rust-crossbeam-channel-0.5.15
                            rust-crossbeam-deque-0.8.6
                            rust-crossbeam-epoch-0.9.18
                            rust-crossbeam-utils-0.8.21
                            rust-crossterm-0.28.1
                            rust-crossterm-0.29.0
                            rust-crossterm-winapi-0.9.1
                            rust-crunchy-0.2.4
                            rust-crypto-bigint-0.5.5
                            rust-crypto-bigint-0.7.0-rc.18
                            rust-crypto-common-0.1.7
                            rust-crypto-common-0.2.1
                            rust-crypto-primes-0.7.0-pre.6
                            rust-csscolorparser-0.6.2
                            rust-ctr-0.9.2
                            rust-ctutils-0.3.2
                            rust-curve25519-dalek-4.1.3
                            rust-curve25519-dalek-derive-0.1.1
                            rust-darling-0.20.11
                            rust-darling-0.21.3
                            rust-darling-0.23.0
                            rust-darling-core-0.20.11
                            rust-darling-core-0.21.3
                            rust-darling-core-0.23.0
                            rust-darling-macro-0.20.11
                            rust-darling-macro-0.21.3
                            rust-darling-macro-0.23.0
                            rust-data-encoding-2.10.0
                            rust-deadpool-0.13.0
                            rust-deadpool-runtime-0.3.1
                            rust-delegate-0.13.5
                            rust-deltae-0.3.2
                            rust-der-0.7.10
                            rust-der-0.8.0
                            rust-deranged-0.5.8
                            rust-derive-builder-0.20.2
                            rust-derive-builder-core-0.20.2
                            rust-derive-builder-macro-0.20.2
                            rust-derive-more-2.1.1
                            rust-derive-more-impl-2.1.1
                            rust-digest-0.10.7
                            rust-digest-0.11.1
                            rust-dirs-6.0.0
                            rust-dirs-sys-0.5.0
                            rust-document-features-0.2.12
                            rust-dyn-clone-1.0.20
                            rust-ecdsa-0.16.9
                            rust-ed25519-2.2.3
                            rust-ed25519-dalek-2.2.0
                            rust-either-1.15.0
                            rust-elliptic-curve-0.13.8
                            rust-encode-unicode-1.0.0
                            rust-enum-dispatch-0.3.13
                            rust-env-home-0.1.0
                            rust-equator-0.4.2
                            rust-equator-macro-0.4.2
                            rust-equivalent-1.0.2
                            rust-erased-serde-0.4.10
                            rust-errno-0.3.14
                            rust-error-code-3.3.2
                            rust-euclid-0.22.13
                            rust-event-listener-4.0.3
                            rust-exr-1.74.0
                            rust-fancy-regex-0.11.0
                            rust-fast-srgb8-1.0.0
                            rust-fax-0.2.6
                            rust-fax-derive-0.2.0
                            rust-fdeflate-0.3.7
                            rust-fdlimit-0.3.0
                            rust-ff-0.13.1
                            rust-fiat-crypto-0.2.9
                            rust-filedescriptor-0.8.3
                            rust-find-msvc-tools-0.1.9
                            rust-finl-unicode-1.4.0
                            rust-fixedbitset-0.4.2
                            rust-flate2-1.1.9
                            rust-fnv-1.0.7
                            rust-foldhash-0.1.5
                            rust-foldhash-0.2.0
                            rust-fsevent-sys-4.1.0
                            rust-funty-2.0.0
                            rust-futures-0.3.32
                            rust-futures-channel-0.3.32
                            rust-futures-core-0.3.32
                            rust-futures-executor-0.3.32
                            rust-futures-io-0.3.32
                            rust-futures-macro-0.3.32
                            rust-futures-sink-0.3.32
                            rust-futures-task-0.3.32
                            rust-futures-util-0.3.32
                            rust-generic-array-0.14.7
                            rust-generic-array-1.3.5
                            rust-getrandom-0.2.17
                            rust-getrandom-0.3.4
                            rust-getrandom-0.4.2
                            rust-ghash-0.5.1
                            rust-gif-0.14.1
                            rust-gimli-0.32.3
                            rust-globset-0.4.18
                            rust-group-0.13.0
                            rust-half-2.7.1
                            rust-hashbrown-0.12.3
                            rust-hashbrown-0.15.5
                            rust-hashbrown-0.16.1
                            rust-hax-lib-0.3.5
                            rust-hax-lib-macros-0.3.5
                            rust-hax-lib-macros-types-0.3.5
                            rust-heck-0.5.0
                            rust-hermit-abi-0.5.2
                            rust-hex-0.4.3
                            rust-hex-literal-0.4.1
                            rust-hkdf-0.12.4
                            rust-hmac-0.12.1
                            rust-home-0.5.12
                            rust-hybrid-array-0.4.7
                            rust-iana-time-zone-0.1.65
                            rust-iana-time-zone-haiku-0.1.2
                            rust-id-arena-2.3.0
                            rust-ident-case-1.0.1
                            rust-image-0.25.9
                            rust-image-webp-0.2.4
                            rust-imgref-1.12.0
                            rust-indexmap-1.9.3
                            rust-indexmap-2.13.0
                            rust-indoc-2.0.7
                            rust-inotify-0.11.1
                            rust-inotify-sys-0.1.5
                            rust-inout-0.1.4
                            rust-instability-0.3.11
                            rust-internal-russh-forked-ssh-key-0.6.16+upstream-0.6.7
                            rust-interpolate-name-0.2.4
                            rust-is-terminal-polyfill-1.70.2
                            rust-itertools-0.14.0
                            rust-itoa-1.0.17
                            rust-jobserver-0.1.34
                            rust-js-sys-0.3.91
                            rust-kasuari-0.4.11
                            rust-kqueue-1.1.1
                            rust-kqueue-sys-1.0.4
                            rust-lab-0.11.0
                            rust-lazy-static-1.5.0
                            rust-leb128fmt-0.1.0
                            rust-lebe-0.5.3
                            rust-libc-0.2.182
                            rust-libcrux-intrinsics-0.0.4
                            rust-libcrux-ml-kem-0.0.4
                            rust-libcrux-platform-0.0.2
                            rust-libcrux-secrets-0.0.4
                            rust-libcrux-sha3-0.0.4
                            rust-libcrux-traits-0.0.4
                            rust-libfuzzer-sys-0.4.12
                            rust-libm-0.2.16
                            rust-libredox-0.1.14
                            rust-line-clipping-0.3.5
                            rust-linux-raw-sys-0.4.15
                            rust-linux-raw-sys-0.12.1
                            rust-litrs-1.0.0
                            rust-lock-api-0.4.14
                            rust-log-0.4.29
                            rust-loop9-0.1.5
                            rust-lru-0.16.3
                            rust-lua-src-550.0.0
                            rust-luajit-src-210.6.6+707c12b
                            rust-mac-address-1.1.8
                            rust-matchers-0.2.0
                            rust-maybe-rayon-0.1.1
                            rust-md5-0.7.0
                            rust-memchr-2.8.0
                            rust-memmem-0.1.1
                            rust-memoffset-0.9.1
                            rust-minimal-lexical-0.2.1
                            rust-miniz-oxide-0.8.9
                            rust-mio-1.1.1
                            rust-mlua-0.11.6
                            rust-mlua-sys-0.10.0
                            rust-mlua-derive-0.11.0
                            rust-moxcms-0.7.11
                            rust-moxcms-0.8.0
                            rust-new-debug-unreachable-1.0.6
                            rust-nix-0.29.0
                            rust-nom-7.1.3
                            rust-nom-8.0.0
                            rust-noop-proc-macro-0.3.0
                            rust-notify-8.2.0
                            rust-notify-types-2.1.0
                            rust-nu-ansi-term-0.50.3
                            rust-num-bigint-0.4.6
                            rust-num-bigint-dig-0.8.6
                            rust-num-conv-0.2.0
                            rust-num-derive-0.4.2
                            rust-num-integer-0.1.46
                            rust-num-iter-0.1.45
                            rust-num-rational-0.4.2
                            rust-num-traits-0.2.19
                            rust-num-cpus-1.17.0
                            rust-num-threads-0.1.7
                            rust-numtoa-0.2.4
                            rust-objc2-0.6.4
                            rust-objc2-encode-4.1.0
                            rust-objc2-foundation-0.3.2
                            rust-object-0.37.3
                            rust-once-cell-1.21.3
                            rust-once-cell-polyfill-1.70.2
                            rust-onig-6.5.1
                            rust-onig-sys-69.9.1
                            rust-opaque-debug-0.3.1
                            rust-option-ext-0.2.0
                            rust-ordered-float-2.10.1
                            rust-ordered-float-4.6.0
                            rust-ordered-float-5.1.0
                            rust-p256-0.13.2
                            rust-p384-0.13.1
                            rust-p521-0.13.3
                            rust-pageant-0.2.0
                            rust-palette-0.7.6
                            rust-palette-derive-0.7.6
                            rust-parking-2.2.1
                            rust-parking-lot-0.12.5
                            rust-parking-lot-core-0.9.12
                            rust-password-hash-0.5.0
                            rust-paste-1.0.15
                            rust-pastey-0.1.1
                            rust-pbkdf2-0.12.2
                            rust-pem-rfc7468-0.7.0
                            rust-pem-rfc7468-1.0.0
                            rust-percent-encoding-2.3.2
                            rust-pest-2.8.6
                            rust-pest-derive-2.8.6
                            rust-pest-generator-2.8.6
                            rust-pest-meta-2.8.6
                            rust-phf-0.11.3
                            rust-phf-codegen-0.11.3
                            rust-phf-generator-0.11.3
                            rust-phf-macros-0.11.3
                            rust-phf-shared-0.11.3
                            rust-pin-project-lite-0.2.17
                            rust-pkcs1-0.8.0-rc.4
                            rust-pkcs5-0.7.1
                            rust-pkcs8-0.10.2
                            rust-pkcs8-0.11.0-rc.11
                            rust-pkg-config-0.3.32
                            rust-plist-1.8.0
                            rust-png-0.18.1
                            rust-poly1305-0.8.0
                            rust-polyval-0.6.2
                            rust-portable-atomic-1.13.1
                            rust-powerfmt-0.2.0
                            rust-ppv-lite86-0.2.21
                            rust-prettyplease-0.2.37
                            rust-primeorder-0.13.6
                            rust-proc-macro-error-attr2-2.0.0
                            rust-proc-macro-error2-2.0.1
                            rust-proc-macro2-1.0.106
                            rust-profiling-1.0.17
                            rust-profiling-procmacros-1.0.17
                            rust-pxfm-0.1.28
                            rust-qoi-0.4.1
                            rust-quantette-0.5.1
                            rust-quick-error-2.0.1
                            rust-quick-xml-0.38.4
                            rust-quote-1.0.45
                            rust-r-efi-5.3.0
                            rust-r-efi-6.0.0
                            rust-radium-0.7.0
                            rust-rand-0.8.5
                            rust-rand-0.9.2
                            rust-rand-chacha-0.3.1
                            rust-rand-chacha-0.9.0
                            rust-rand-core-0.6.4
                            rust-rand-core-0.9.5
                            rust-rand-core-0.10.0-rc-3
                            rust-ratatui-0.30.0
                            rust-ratatui-core-0.1.0
                            rust-ratatui-crossterm-0.1.0
                            rust-ratatui-macros-0.7.0
                            rust-ratatui-termion-0.1.0
                            rust-ratatui-termwiz-0.1.0
                            rust-ratatui-widgets-0.3.0
                            rust-rav1e-0.8.1
                            rust-ravif-0.12.0
                            rust-rayon-1.11.0
                            rust-rayon-core-1.13.0
                            rust-redox-syscall-0.5.18
                            rust-redox-users-0.5.2
                            rust-ref-cast-1.0.25
                            rust-ref-cast-impl-1.0.25
                            rust-regex-1.12.3
                            rust-regex-automata-0.4.14
                            rust-regex-syntax-0.8.10
                            rust-rfc6979-0.4.0
                            rust-rgb-0.8.53
                            rust-ring-0.17.14
                            rust-rsa-0.10.0-rc.12
                            rust-russh-0.57.1
                            rust-russh-cryptovec-0.52.0
                            rust-russh-util-0.52.0
                            rust-rustc-demangle-0.1.27
                            rust-rustc-hash-2.1.1
                            rust-rustc-version-0.4.1
                            rust-rustix-0.38.44
                            rust-rustix-1.1.4
                            rust-rustversion-1.0.22
                            rust-ryu-1.0.23
                            rust-safe-arch-0.9.3
                            rust-salsa20-0.10.2
                            rust-same-file-1.0.6
                            rust-schemars-0.9.0
                            rust-schemars-1.2.1
                            rust-scopeguard-1.2.0
                            rust-scrypt-0.11.0
                            rust-sec1-0.7.3
                            rust-semver-1.0.27
                            rust-serde-1.0.228
                            rust-serde-value-0.7.0
                            rust-serde-core-1.0.228
                            rust-serde-derive-1.0.228
                            rust-serde-json-1.0.149
                            rust-serde-spanned-1.0.4
                            rust-serde-with-3.17.0
                            rust-serde-with-macros-3.17.0
                            rust-serdect-0.4.2
                            rust-sha1-0.10.6
                            rust-sha1-0.11.0-rc.5
                            rust-sha2-0.10.9
                            rust-sha2-0.11.0-rc.5
                            rust-sharded-slab-0.1.7
                            rust-shlex-1.3.0
                            rust-signal-hook-0.3.18
                            rust-signal-hook-0.4.3
                            rust-signal-hook-mio-0.2.5
                            rust-signal-hook-registry-1.4.8
                            rust-signal-hook-tokio-0.4.0
                            rust-signature-2.2.0
                            rust-signature-3.0.0-rc.6
                            rust-simd-adler32-0.3.8
                            rust-simd-helpers-0.1.0
                            rust-simdutf8-0.1.5
                            rust-siphasher-1.0.2
                            rust-slab-0.4.12
                            rust-smallvec-1.15.1
                            rust-socket2-0.6.3
                            rust-spin-0.9.8
                            rust-spki-0.7.3
                            rust-spki-0.8.0-rc.4
                            rust-ssh-cipher-0.2.0
                            rust-ssh-encoding-0.2.0
                            rust-stable-deref-trait-1.2.1
                            rust-static-assertions-1.1.0
                            rust-strsim-0.11.1
                            rust-strum-0.27.2
                            rust-strum-macros-0.27.2
                            rust-subtle-2.6.1
                            rust-syn-1.0.109
                            rust-syn-2.0.117
                            rust-syntect-5.3.0
                            rust-tap-1.0.1
                            rust-terminfo-0.9.0
                            rust-termion-4.0.6
                            rust-termios-0.3.3
                            rust-termwiz-0.23.3
                            rust-thiserror-1.0.69
                            rust-thiserror-2.0.18
                            rust-thiserror-impl-1.0.69
                            rust-thiserror-impl-2.0.18
                            rust-thread-local-1.1.9
                            rust-tiff-0.10.3
                            rust-tikv-jemalloc-sys-0.6.1+5.3.0-1-ge13ca993e8ccb9ba9847cc330696e02839f328f7
                            rust-tikv-jemallocator-0.6.1
                            rust-time-0.3.47
                            rust-time-core-0.1.8
                            rust-time-macros-0.2.27
                            rust-tls-codec-0.4.2
                            rust-tls-codec-derive-0.4.2
                            rust-tokio-1.50.0
                            rust-tokio-macros-2.6.1
                            rust-tokio-stream-0.1.18
                            rust-tokio-util-0.7.18
                            rust-toml-1.0.6+spec-1.1.0
                            rust-toml-datetime-1.0.0+spec-1.1.0
                            rust-toml-parser-1.0.9+spec-1.1.0
                            rust-toml-writer-1.0.6+spec-1.1.0
                            rust-tracing-0.1.44
                            rust-tracing-appender-0.2.4
                            rust-tracing-attributes-0.1.31
                            rust-tracing-core-0.1.36
                            rust-tracing-log-0.2.0
                            rust-tracing-subscriber-0.3.22
                            rust-trash-5.2.5
                            rust-twox-hash-2.1.2
                            rust-typed-path-0.12.3
                            rust-typeid-1.0.3
                            rust-typenum-1.19.0
                            rust-ucd-trie-0.1.7
                            rust-unicode-ident-1.0.24
                            rust-unicode-segmentation-1.12.0
                            rust-unicode-truncate-2.0.1
                            rust-unicode-width-0.2.2
                            rust-unicode-xid-0.2.6
                            rust-universal-hash-0.5.1
                            rust-untrusted-0.9.0
                            rust-urlencoding-2.1.3
                            rust-utf8parse-0.2.2
                            rust-uuid-1.22.0
                            rust-uzers-0.12.2
                            rust-v-frame-0.3.9
                            rust-valuable-0.1.1
                            rust-vergen-9.1.0
                            rust-vergen-gitcl-9.1.0
                            rust-vergen-lib-9.1.0
                            rust-version-check-0.9.5
                            rust-vtparse-0.6.2
                            rust-walkdir-2.5.0
                            rust-wasi-0.11.1+wasi-snapshot-preview1
                            rust-wasip2-1.0.2+wasi-0.2.9
                            rust-wasip3-0.4.0+wasi-0.3.0-rc-2026-01-06
                            rust-wasm-bindgen-0.2.114
                            rust-wasm-bindgen-futures-0.4.64
                            rust-wasm-bindgen-macro-0.2.114
                            rust-wasm-bindgen-macro-support-0.2.114
                            rust-wasm-bindgen-shared-0.2.114
                            rust-wasm-encoder-0.244.0
                            rust-wasm-metadata-0.244.0
                            rust-wasmparser-0.244.0
                            rust-web-sys-0.3.91
                            rust-weezl-0.1.12
                            rust-wezterm-bidi-0.2.3
                            rust-wezterm-blob-leases-0.1.1
                            rust-wezterm-color-types-0.3.0
                            rust-wezterm-dynamic-0.2.1
                            rust-wezterm-dynamic-derive-0.1.1
                            rust-wezterm-input-types-0.1.0
                            rust-which-8.0.1
                            rust-wide-0.8.3
                            rust-winapi-0.3.9
                            rust-winapi-i686-pc-windows-gnu-0.4.0
                            rust-winapi-util-0.1.11
                            rust-winapi-x86-64-pc-windows-gnu-0.4.0
                            rust-windows-0.56.0
                            rust-windows-0.62.2
                            rust-windows-collections-0.3.2
                            rust-windows-core-0.56.0
                            rust-windows-core-0.62.2
                            rust-windows-future-0.3.2
                            rust-windows-implement-0.56.0
                            rust-windows-implement-0.60.2
                            rust-windows-interface-0.56.0
                            rust-windows-interface-0.59.3
                            rust-windows-link-0.2.1
                            rust-windows-numerics-0.3.1
                            rust-windows-result-0.1.2
                            rust-windows-result-0.4.1
                            rust-windows-strings-0.5.1
                            rust-windows-sys-0.52.0
                            rust-windows-sys-0.59.0
                            rust-windows-sys-0.60.2
                            rust-windows-sys-0.61.2
                            rust-windows-targets-0.52.6
                            rust-windows-targets-0.53.5
                            rust-windows-threading-0.2.1
                            rust-windows-aarch64-gnullvm-0.52.6
                            rust-windows-aarch64-gnullvm-0.53.1
                            rust-windows-aarch64-msvc-0.52.6
                            rust-windows-aarch64-msvc-0.53.1
                            rust-windows-i686-gnu-0.52.6
                            rust-windows-i686-gnu-0.53.1
                            rust-windows-i686-gnullvm-0.52.6
                            rust-windows-i686-gnullvm-0.53.1
                            rust-windows-i686-msvc-0.52.6
                            rust-windows-i686-msvc-0.53.1
                            rust-windows-x86-64-gnu-0.52.6
                            rust-windows-x86-64-gnu-0.53.1
                            rust-windows-x86-64-gnullvm-0.52.6
                            rust-windows-x86-64-gnullvm-0.53.1
                            rust-windows-x86-64-msvc-0.52.6
                            rust-windows-x86-64-msvc-0.53.1
                            rust-winnow-0.7.15
                            rust-winsafe-0.0.19
                            rust-wit-bindgen-0.51.0
                            rust-wit-bindgen-core-0.51.0
                            rust-wit-bindgen-rust-0.51.0
                            rust-wit-bindgen-rust-macro-0.51.0
                            rust-wit-component-0.244.0
                            rust-wit-parser-0.244.0
                            rust-wyz-0.5.1
                            rust-y4m-0.8.0
                            rust-yazi-prebuilt-0.1.0
                            rust-zerocopy-0.8.40
                            rust-zerocopy-derive-0.8.40
                            rust-zeroize-1.8.2
                            rust-zeroize-derive-1.4.3
                            rust-zmij-1.0.21
                            rust-zune-core-0.4.12
                            rust-zune-core-0.5.1
                            rust-zune-inflate-0.2.54
                            rust-zune-jpeg-0.4.21
                            rust-zune-jpeg-0.5.12))
                     (ycwd =>
                           (list rust-adler2-2.0.0
                                 rust-android-tzdata-0.1.1
                                 rust-android-system-properties-0.1.5
                                 rust-autocfg-1.4.0
                                 rust-bitflags-2.8.0
                                 rust-bumpalo-3.16.0
                                 rust-cc-1.2.10
                                 rust-cfg-if-1.0.0
                                 rust-chrono-0.4.39
                                 rust-core-foundation-sys-0.8.7
                                 rust-crc32fast-1.4.2
                                 rust-errno-0.3.10
                                 rust-flate2-1.0.35
                                 rust-hex-0.4.3
                                 rust-iana-time-zone-0.1.61
                                 rust-iana-time-zone-haiku-0.1.2
                                 rust-js-sys-0.3.77
                                 rust-libc-0.2.169
                                 rust-linux-raw-sys-0.4.15
                                 rust-log-0.4.25
                                 rust-miniz-oxide-0.8.3
                                 rust-num-traits-0.2.19
                                 rust-once-cell-1.20.2
                                 rust-proc-macro2-1.0.93
                                 rust-procfs-0.17.0
                                 rust-procfs-core-0.17.0
                                 rust-quote-1.0.38
                                 rust-rustix-0.38.43
                                 rust-rustversion-1.0.19
                                 rust-shlex-1.3.0
                                 rust-syn-2.0.96
                                 rust-unicode-ident-1.0.14
                                 rust-wasm-bindgen-0.2.100
                                 rust-wasm-bindgen-backend-0.2.100
                                 rust-wasm-bindgen-macro-0.2.100
                                 rust-wasm-bindgen-macro-support-0.2.100
                                 rust-wasm-bindgen-shared-0.2.100
                                 rust-windows-core-0.52.0
                                 rust-windows-sys-0.59.0
                                 rust-windows-targets-0.52.6
                                 rust-windows-aarch64-gnullvm-0.52.6
                                 rust-windows-aarch64-msvc-0.52.6
                                 rust-windows-i686-gnu-0.52.6
                                 rust-windows-i686-gnullvm-0.52.6
                                 rust-windows-i686-msvc-0.52.6
                                 rust-windows-x86-64-gnu-0.52.6
                                 rust-windows-x86-64-gnullvm-0.52.6
                                 rust-windows-x86-64-msvc-0.52.6)))
